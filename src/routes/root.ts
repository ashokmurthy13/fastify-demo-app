import { FastifyPluginAsyncTypebox } from '@fastify/type-provider-typebox'
import { Type } from '@sinclair/typebox'

const root: FastifyPluginAsyncTypebox = async (fastify, opts)  => {

    // 1. Define shape of your data
  const loginSchema = {
    body: Type.Object({
      username: Type.String(),
      password: Type.String({
        minLength: 8
      })
    }),
    response: {
      200: Type.Object({
        success: Type.Boolean(),
        token: Type.String()
      })
    }
  }

  // 2. Register the route with the schema
  fastify.post('/login', {schema: loginSchema}, async (request, reply) => {
    return { success: true, token: "abcd-1234" }
  })
}

export default root
