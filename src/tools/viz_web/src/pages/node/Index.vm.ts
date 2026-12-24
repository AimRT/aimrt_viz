import { ConnectionStatus, connectorContext, onAgentConnected, onTimerTick } from '@/contexts/ConnectorContext';
import { GetNodeIndexInfo } from '@/apis/system';
import { useContext } from '@/utils';
import { ElMessage } from 'element-plus';
import { watchEffect, ref } from 'vue';
import { useModel } from './Index.model';
import type { PageViewModel, NodeBaseStaticInfo, NodeBaseDynamicInfo } from './Index';
import { sortArray } from '@/hooks/useSortedPagination';

export const useViewModel = (): PageViewModel => {
  const [pageModel] = useModel();
  const { nodeList, nodeStaticList, nodeDynamicList } = pageModel;
  const connectorRuntimeData = useContext(connectorContext);
  const isFirstLoadDone = ref(false); // 确保在onAgentConnected执行前不会触发定时器任务

  const fetchNodeIndexInfo = async () => {
    try {
      const response = await GetNodeIndexInfo();
      nodeStaticList.value = response.data.node_base_static_info_list?.node_base_static_info_list || [];
      nodeDynamicList.value = response.data.node_base_dynamic_info_list?.node_base_dynamic_info_list || [];

      // 排序静态和动态列表
      nodeStaticList.value = sortArray(nodeStaticList.value, 'node_name');
      nodeDynamicList.value = sortArray(nodeDynamicList.value, 'node_name');

      // 节点数不变时也可能发生节点替换或进程重启，按本次响应重新匹配。
      const dynamicByName = new Map(nodeDynamicList.value.map((info) => [info.node_name, info]));
      nodeList.value = nodeStaticList.value.map((staticInfo: NodeBaseStaticInfo) => ({
        static_info: staticInfo,
        dynamic_info: dynamicByName.get(staticInfo.node_name) || ({} as NodeBaseDynamicInfo)
      }));
    } catch (error) {
      console.error('Node 索引信息请求失败', error);
      ElMessage({
        message: `Node 索引信息请求失败`,
        type: 'error',
        duration: 4000,
        offset: 20,
        customClass: 'header-message'
      });
    }
  };

  // 待连接成功后请求一次全量信息
  onAgentConnected(() => {
    const unwatch = watchEffect(async () => {
      if (connectorRuntimeData?.value?.connectionStatus === ConnectionStatus.Connected && !isFirstLoadDone.value) {
        isFirstLoadDone.value = true;
        await fetchNodeIndexInfo();
        unwatch();
      }
    });
  });

  // 定时请求以更新动态数据
  onTimerTick(() => {
    if (connectorRuntimeData?.value?.connectionStatus !== ConnectionStatus.Connected || !isFirstLoadDone.value) return;
    fetchNodeIndexInfo();
  });

  return [pageModel, {}];
};
