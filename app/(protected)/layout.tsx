import { AppSidebar } from "@/components/shared";
import { SidebarProvider, SidebarTrigger } from "@/components/ui/sidebar";

export default function SideBarLayout({children}: {children:React.ReactNode}) {
    return(
        <SidebarProvider>
        <AppSidebar/> 
        <main className="w-full">
          <SidebarTrigger/>
          {children}
        </main>
       </SidebarProvider>
    )
}