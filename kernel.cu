__global__ void add(const float* a, const float* b, float* c, int length) {
  uint i = blockDim.x * blockIdx.x + threadIdx.x;

  if (i < length) c[i] = a[i] + b[i];
}