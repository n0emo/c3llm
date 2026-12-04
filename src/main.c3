module c3llm;
import std::io;
import std::math::random;
import std::collections::list;

struct NeuralNet
{
    float16[3][8] layer_1;
    float16[8][8] layer_2;
    float16[8][1] layer_3;
}

fn void NeuralNet.randomize(NeuralNet *nn)
{
    for (int i = 0; i < nn.layer_1.len; i++) 
    {
        for (int j = 0; j < nn.layer_1[i].len; j++)
        {
            nn.layer_1[i][j] = (float16)(random::rnd());
        }
    }

    for (int i = 0; i < nn.layer_2.len; i++) 
    {
        for (int j = 0; j < nn.layer_2[i].len; j++)
        {
            nn.layer_2[i][j] = (float16)(random::rnd());
        }
    }

    for (int i = 0; i < nn.layer_3.len; i++) 
    {
        for (int j = 0; j < nn.layer_3[i].len; j++)
        {
            nn.layer_3[i][j] = (float16)(random::rnd());
        }
    }
}

fn float16[1] NeuralNet.infere(NeuralNet *nn, float16[3] inputs)
{
    float16[8] result_1 = {};
    for (int i = 0; i < nn.layer_1.len; i++)
    {
        for (int j = 0; j < nn.layer_1[i].len; j++)
        {
            result_1[i] += inputs[j] * nn.layer_1[i][j];
        }
    }

    float16[8] result_2 = {};
    for (int i = 0; i < nn.layer_2.len; i++)
    {
        for (int j = 0; j < nn.layer_2[i].len; j++)
        {
            result_2[i] += result_1[j] * nn.layer_2[i][j];
        }
    }

    float16[1] result_3 = {};
    for (int i = 0; i < nn.layer_3.len; i++)
    {
        for (int j = 0; j < nn.layer_3[i].len; j++)
        {
            result_3[i] += result_2[j] * nn.layer_3[i][j];
        }
    }

    return result_3;
}

struct TrainingData
{
    float16[3] inputs;
    float16[1] outputs;
}

fn List{TrainingData} get_training_data()
{
    const SIZE = 10000;

    List{TrainingData} data = {};
    data.init(mem, SIZE);

    for (int i = 0; i < SIZE; i++)
    {
        float16 a = (float16)(random::rnd());
        float16 b = (float16)(random::rnd());
        float16 r = 0.0;
        int op = random::rand(4);
        switch(op)
        {
            case 0:
                r = a + b;
            case 1:
                r = a - b;
            case 2:
                r = a * b;
            case 3:
                r = a / b;
        }

        data.push((TrainingData){
            .inputs = {a, b, (float16)op / 4.0},
            .outputs = {r},
        });
    }

    return data;
}

fn int main(String[] args)
{
    NeuralNet nn = {};
    nn.randomize();

    List{TrainingData} data = get_training_data();
    defer data.free();

    // TODO: Implement backpropagation
    // TODO: Train NeuralNet

    float16[3] inputs = { 0.1, 0.2, 0.0 };
    float16[1] outputs = nn.infere(inputs);

    for (int i = 0; i < lengthof(inputs); i++) {
        io::printf("%f ", (float)(inputs[i]));
    }
    io::printn("");
    for (int i = 0; i < lengthof(outputs); i++) {
        io::printf("%f ", (float)(outputs[i]));
    }
    io::printn("");

    return 0;
}
