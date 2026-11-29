import { onRequest as __sitemap_xml_js_onRequest } from "M:\\MMP\\Morgann Music Lyrics\\functions\\sitemap.xml.js"
import { onRequest as ___middleware_js_onRequest } from "M:\\MMP\\Morgann Music Lyrics\\functions\\_middleware.js"

export const routes = [
    {
      routePath: "/sitemap.xml",
      mountPath: "/",
      method: "",
      middlewares: [],
      modules: [__sitemap_xml_js_onRequest],
    },
  {
      routePath: "/",
      mountPath: "/",
      method: "",
      middlewares: [___middleware_js_onRequest],
      modules: [],
    },
  ]