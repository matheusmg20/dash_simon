import {
  Sidebar,
  SidebarContent,
  SidebarFooter,
  SidebarGroup,
  SidebarHeader,
} from "@/components/ui/sidebar";
import { FcStatistics } from "react-icons/fc";

export function AppSidebar() {
  return (
    <Sidebar className="text-white">
      <SidebarHeader className="py-7 border-b border-gray-700">
        <div className="flex justify-center items-center gap-x-3 ">
          <div>
            <FcStatistics className="bg-brand-light py-1 px-1 w-13 h-13 rounded-[11px]" />
          </div>
          <div>
            <div className="font-semibold text-[18px]">Portal BI's</div>
            <div className="text-[12px] text-gray-400">
              GESTÃO DE DASHBOARDS
            </div>
          </div>
        </div>
      </SidebarHeader>
      <SidebarContent className="py-7 indent-8">
        <div>1</div>
        <div>2</div>
        <div>3</div>
      </SidebarContent>
      <SidebarFooter />
    </Sidebar>
  );
}
