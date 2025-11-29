import type { Metadata } from "next";
import {  Geist_Mono } from "next/font/google";
import "./globals.css";

const geistMono = Geist_Mono({
  variable: "--font-geist-mono",
  subsets: ["latin"],
});

export const metadata: Metadata = {
  title: "ImpDev: Платформа для обучения",
  description: "Платформа для обучения по программирования,в которой вы можете найти всю необходимое чтобы обучиться программированию",
};

export default function RootLayout({
  children,
}: Readonly<{
  children: React.ReactNode;
}>) {
  return (
    <html lang="ru">
      <body
        className={`${geistMono.variable} antialiased`}
      >
       {children}
      </body>
    </html>
  );
}
