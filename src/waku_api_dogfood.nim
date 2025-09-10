import std/options
import chronos, results, chronicles
import library/libwaku_api
import library/libwaku_conf

proc main() {.async.} =
  echo("Starting Waku node...")
  
  # Create a basic configuration for the Waku node
  let config = LibWakuConf(
    mode: WakuMode.Relay,
    networkConf: NetworkConf(
      bootstrapNodes: @[],
      staticStoreNodes: @[],
      clusterId: 0,
      shardingMode: ShardingMode.AutoSharding,
      autoShardingConf: some(AutoShardingConf(numShardsInCluster: 8)),
      messageValidation: none(MessageValidation)
    ),
    storeConfirmation: false
  )
  
  # Create the node using the library API's createNode function
  let nodeResult = await createNode(config)
  if nodeResult.isErr():
    echo("Failed to create node: ", nodeResult.error)
    quit(1)
  
  echo("Waku node created successfully!")
  let node = nodeResult.get()
  
  # Start the node
  await node.start()
  echo("Node started successfully!")
  
  # Keep the node running
  echo("Node is running. Press Ctrl+C to stop.")
  while true:
    await sleepAsync(1.seconds)

when isMainModule:
  waitFor main()
