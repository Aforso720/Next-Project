import { Calendar, Home, Book, Search, Calculator , SquareStar , ChartNoAxesCombined , UserStar} from "lucide-react"

import {
  Sidebar,
  SidebarContent,
  SidebarGroup,
  SidebarGroupContent,
  SidebarGroupLabel,
  SidebarMenu,
  SidebarMenuButton,
  SidebarMenuItem,
} from "@/components/ui/sidebar"
import { NavUser } from "./index"
import Link from "next/link"

  const pages = [
    {
      title: "Главное",
      url: "/",
      icon: Home,
    },
    {
      title: "Обучение",
      url: "/education",
      icon: Book,
    },
    {
      title: "Практика",
      url: "/practice",
      icon: Calculator,
    },
    {
      title: "Теория",
      url: "#",
      icon: Search,
    },
    // {
    //   title: "Методики",
    //   url: "#",
    //   icon: Calendar,
    // },
  ]

  // const teamELem = [
  //   {
  //     title: "Заказы",
  //     url: "#",
  //     icon: SquareStar,
  //   },
  //   {
  //     title: "Статистика",
  //     url: "#",
  //     icon: ChartNoAxesCombined,
  //   },
  //   {
  //     title: "Рейтинг",
  //     url: "#",
  //     icon: UserStar,
  //   },
  // ]



export function AppSidebar() {
  return (
    <Sidebar variant="floating" collapsible="icon">
      <NavUser user={{
        name:'ilishan',
        email:'alaudinovis@mail.ru',
        avatar:'',
      }}/>
      <SidebarContent>
        <SidebarGroup>
          <SidebarGroupContent>
            <SidebarMenu>
              {pages.map((item) => (
                <SidebarMenuItem key={item.title}>
                  <SidebarMenuButton asChild>
                    <Link href={item.url}>
                      <item.icon />
                      <span>{item.title}</span>
                    </Link>
                  </SidebarMenuButton>
                </SidebarMenuItem>
              ))}
            </SidebarMenu>
          </SidebarGroupContent>
        </SidebarGroup>
        {/* <SidebarGroup>
          <SidebarGroupLabel className="text-xl">Команда</SidebarGroupLabel>
          <SidebarGroupContent>
            <SidebarMenu>
              {teamELem.map((item) => (
                <SidebarMenuItem key={item.title}>
                  <SidebarMenuButton asChild>
                    <Link href={item.url}>
                      <item.icon />
                      <span>{item.title}</span>
                    </Link>
                  </SidebarMenuButton>
                </SidebarMenuItem>
              ))}
            </SidebarMenu>
          </SidebarGroupContent>
        </SidebarGroup> */}
      </SidebarContent>
    </Sidebar>
  )
}