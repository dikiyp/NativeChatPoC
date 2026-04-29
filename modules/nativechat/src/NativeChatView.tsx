import { requireNativeViewManager } from 'expo-modules-core';
import * as React from 'react';
import { ViewProps } from 'react-native';

export type MessageItem = {
  id: string;
  text: string;
  isExpanded: boolean;
};

export type NativeChatViewProps = {
  data: MessageItem[];
  onMessagePress?: (event: { nativeEvent: { id: string } }) => void;
} & ViewProps;

const NativeView: React.ComponentType<NativeChatViewProps> =
  requireNativeViewManager('NativeChat');

export default function NativeChatView(props: NativeChatViewProps) {
  return <NativeView {...props} />;
}