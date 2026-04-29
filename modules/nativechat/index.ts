// Reexport the native module. On web, it will be resolved to NativeChatModule.web.ts
// and on native platforms to NativeChatModule.ts
export { default } from './src/NativeChatModule';
export { default as NativeChatView } from './src/NativeChatView';
export * from  './src/NativeChat.types';
