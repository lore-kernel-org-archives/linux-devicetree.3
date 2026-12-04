Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399613;
	b=SPj2qOOFiGLvd7eCeUWHf9v3lxV/rXwLG7yc9UriKU0UA6lsfU/zh6i7jm3zTetBp7DI
	 gG2ure02E3lf6E76pyInpczUEPfhOWlob33uTYLCsBKtUfthKTocdtfWvFlrdSmnxFX/T
	 QZ/an1X0dhF8GlIvLusPF39ETdLV9guh1W0EbwA7gADslakxwP/Lgz0hUObkECzflUasT
	 xj56h5wu317y1aOzXejk1x/xoyQRS4LWrUFmMeigsiYZ2z9IShY4GgJVvfDVMJZO3teu+
	 FgsD4oDPQWQ/tfJ/iNGsCSXYTKzG2IRuzage/PohDB2r7z2vJ3sutc1Y+29f7u0069w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=pU00y6ZXZp2/m5IiYMuEoa3EZ2Cw1dtKHvVqjAksugM=;
	b=ReODy6GRHuOyrzrOklHfS4jy4PavyXsIxImvnVM83yHPV37Jc76OSq5dK6my+PEbkpB4
	 joiRW5dGvnlhJzU574rg4r3zOBzRBT3CIIbQ1gTX7NO4WfFDVtDrnEpkTP7jPDuqJAE+9
	 543kiklwHfgclr7w3LTocTDcgtc8aGH0ndRJAlakpxBpHq/7CN6vVDsIXD9ZKcXRSVFZP
	 9yhRQ9oWgN+LZ696YPn3EWCsSpeoOdCrwBbv3GWkhRGtNeN0ZMRvrb28BHEeDbbPStYWx
	 NJiEi4NYP6gBYVDVK72Jdomsyf7R5n3q/ManIVz0GG3ARvtRqApdSnUVfiknxIRBlEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PlYEJUH8;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81D74606A6B4
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 15:53:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81D74606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PlYEJUH8
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a9be758734so964597f8f.1
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 07:53:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796399612; x=1797004412; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pU00y6ZXZp2/m5IiYMuEoa3EZ2Cw1dtKHvVqjAksugM=;
        b=PlYEJUH8EVw5Q1/9RnFPrcvf2yOZhXQDq99edlHSd80gA2j27iYQv5JhsqSs5+wrGg
         KgSkzl7oCs375e6shKpOBTuFfs2/AAA1u3fmrQ2cszMEXQV7ZBHTD61N53XGVo0r4k8E
         K2sVA4tU5a25qh4iaV0IuLoeogkWEXasKoqi48tF6ymNhM+1JT834/pKJhee6tQVhk11
         xuHUJpN7J4k2laK5cwP7pb9qgR13xFWYVDRkge0oaLEqk6kgNMruIlNe+BPCqaoYXZkU
         LlWkHGYjXIPKPo0bWola1TvOahPpL2H7coH03X4KqIYdvK3WI75uB0dJNI4nlyggfNsF
         hjzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399612; x=1797004412;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pU00y6ZXZp2/m5IiYMuEoa3EZ2Cw1dtKHvVqjAksugM=;
        b=fJnTj/9v4g/ywtIPOKvDKIzf/gc/gVEeUgSBseyRp8586QX3bd+UuF/eBGpfwqek1o
         ZNUPhLR7WOeYSW2CsN1gDT5bQFpdoYQPvxL+AmTmKevCLAJzjh79Wxo1VF5x9tRAWc7k
         80STlh5UJ0aDdfbPnd1tdpRys/s6ktIy4JzKWEOeK26YBNjXZf8efPpRiaLNL6aP7d8m
         EYrxkgzd9tz38gy24N3V/Dyh/xsgGE/nWS4lneSTnDdBRr0ANCMZA1Suv67sO83kiqnO
         D6rwvxGJn08vMX+TxKigAENPUxrpxG3eTe50sQSnKjzv5cEzSBRgDtEWCMWqAg0ctSpJ
         0+qg==
X-Forwarded-Encrypted: i=1; AL+hErHwsweHeji59MrJ4JZb5NZNFlnmDKvkrNCzxhlQedFVjZ4M01D+87KfNnaW5Zka/R7o3JqLuPyVf02H@vger.kernel.org
X-Gm-Message-State: AB4q+uHoGTNzIweCuDRHtrTbCW/NKD3T17UUKeFZNSZa5GixFwBsTo5w
	Mf3QN1ls/E6iE99s+c049xqLtVpchwSUkJg6c+nWc1xScM5Oo6MlYRQ8QtsRXRwa9Ebnij1lv/T
	ToU3a
X-Gm-Gg: AZFdTZflTZJNDERscJXPhIkjsmRhvsC721q35EIPv9rkmhxcBaWWqoXYV4jf5CeBVBP
	WV0jhFFGf6B2fU+91L3X3CkQkP1gc6ix5HzUPhnfSqkdPls1vpTpavJ6DtuKf3ZBRf/0z1JHBZt
	OUIg/NaCINdcAA3TvGp8lAXxqABTxwO544Jxa5Bx315cTDOjCuL063JHQiJ/MXovceDk+X0/wtA
	C3tRkqt8qHN6i2wi4YxPvHaMQkc5hPrVdwPipkWnBzqcCX2yzztGtpk0jIEunzHRcOCE7sCWRWI
	k/W8/PV46ggx3Mb6P0Uk/J07uUEAAX0rlU6+QirSUJ2QM1oToMGJ2mQnAwEwFx+0YifJ5d5XWHH
	ntm8EzHlrR+Cf9d44p3ZgR3WP/K9wShFDeDmQ997cltVWNwZBtwgNoZ5nj3Iv509xcnSYmHYWjS
	bH8TIkWSKXyZLZCQz6Z3C3txL9sMU2gMmD2uY4SDdM994OSy8z700eaNMDr3ZUuLgfM4xYY5Ml/
	3Kd5eWHEhkso4tLs7Vu+RepdOaGF0NhPoXNANt/9mC8cAqymX28y/n1VwaU+EG4vAwjAGXK1wCL
	mdrEmg8YDH7mpVXkGv/GBNBV5Vu1YzWNPzmo7jt6+w/vt8BAMQ==
X-Received: by 2002:a05:6000:2b89:b0:4b3:71c7:42bb with SMTP id ffacd0b85a97d-4d1e8dbce66mr3096847f8f.19.1796399611831;
        Fri, 04 Dec 2026 07:53:31 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb63sm6397857f8f.37.2026.12.04.07.53.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:53:31 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Fri, 04 Dec 2026 16:53:18 +0100
Subject: [PATCH v3 10/19] ASoC: qcom: lpass-cdc-dma: add support for WSA
 codec DMA
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-topic-sm8650-el2-v3-10-8384ef0ac751@linaro.org>
References: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
In-Reply-To: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Srinivasa Rao Mandadapu <quic_srivasam@quicinc.com>, 
 Venkata Prasad Potturu <quic_potturu@quicinc.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Rohit kumar <quic_rohkumar@quicinc.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4127;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=/ovRO+UOcxnf5QLSf5azXxbgOEDV96r9W1Eg013mBDQ=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrEuHtQ9w7bOfrRium9xJPq2v9CN3pK/P3xqrxdCrf
 qHDK7x2JAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxLh7QAKCRB33NvayMhJ0YWVD/
 4szrNsEuWzaEfWVn1XqpuYuKczTSmW6Atj6vOb6Ah49FdzLegNRxyZtaMkkh+8ngHycfZjNuIUPvV5
 QkUyHvlzSDqSnEFq/2YXJKkxLFshKjtKJDdhwSZMY1owgMFDPE0+a8Psyr4SlUw8WR/QraqZ1sULKf
 F+JBUV5vmSWIrVcVNfo+WDBvoc8+39ILH9YaXA4reYo9SEl4Lmo03xZnTjabu6k4k2ECy1OquTlW34
 mcF/ypVmAInavJVrCxPe1q/LrNb4zmGKd2Zc8EOdG49S2D+QItf/Egd0D5d4lmtiT+CTFUi4DuRN0s
 ylPcV/oYRAPn3cEasBCH+JSvpytYNhzGQaPE3bf4z3vUO+gUtOWrcNJvoPBBv2h3l0yOiEbiYtgDQd
 9D8oHWF7b891OH7mdkJKVrsv4aPlTRAIgfvzUI/b2pgaHNB9f1ES88BDbAioS/s/sPcxG/LTTeUMgi
 i2XoS4dyLgPQ75ppBv21aQHmhLcTwRebLZWXVl5azsgg8AE6Bjq7K3uFTP6BhlPz1QH7QpdsXopJp3
 P4YADKDgjpRo4KmVD1ARzTawirmY2nteY5dsKVcHZswUu76V5muA6H/GsYygs5pgCBxCIkfkZDihKK
 oRQokWU6SSKDMpxkkW8045W88zu/DMvOyllpEkW6Ikwf9gNGYbab+W6oVRfQ==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Add the plumbing for the WSA interface in the lpass codec
DMA driver.

The WSA interface uses the same LPM buffer as RXTX and
need to enable more LPM codec mem clocks.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/lpass-cdc-dma.c | 36 ++++++++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/sound/soc/qcom/lpass-cdc-dma.c b/sound/soc/qcom/lpass-cdc-dma.c
index 2dc8c75c4bf0..d7f85a4f9d99 100644
--- a/sound/soc/qcom/lpass-cdc-dma.c
+++ b/sound/soc/qcom/lpass-cdc-dma.c
@@ -54,6 +54,14 @@ static void __lpass_get_dmactl_handle(struct snd_pcm_substream *substream, struc
 		*dmactl = drvdata->va_wr_dmactl;
 		*id = pcm_data->dma_ch - v->va_wrdma_channel_start;
 		break;
+	case LPASS_CDC_DMA_WSA_RX0 ... LPASS_CDC_DMA_WSA_RX9:
+		*dmactl = drvdata->wsa_rd_dmactl;
+		*id = pcm_data->dma_ch;
+		break;
+	case LPASS_CDC_DMA_WSA_TX0 ... LPASS_CDC_DMA_WSA_TX8:
+		*dmactl = drvdata->wsa_wr_dmactl;
+		*id = pcm_data->dma_ch - v->wsa_wrdma_channel_start;
+		break;
 	default:
 		dev_err(soc_runtime->dev, "invalid dai id for dma ctl: %d\n", dai_id);
 		break;
@@ -68,49 +76,68 @@ static int __lpass_get_codec_dma_intf_type(int dai_id)
 	case LPASS_CDC_DMA_RX0:
 	case LPASS_CDC_DMA_TX0:
 	case LPASS_CDC_DMA_VA_TX0:
+	case LPASS_CDC_DMA_WSA_TX0:
+	case LPASS_CDC_DMA_WSA_RX0:
 		ret = LPASS_CDC_DMA_INTERFACE1;
 		break;
 	case LPASS_CDC_DMA_RX1:
 	case LPASS_CDC_DMA_TX1:
 	case LPASS_CDC_DMA_VA_TX1:
+	case LPASS_CDC_DMA_WSA_RX1:
+	case LPASS_CDC_DMA_WSA_TX1:
 		ret = LPASS_CDC_DMA_INTERFACE2;
 		break;
 	case LPASS_CDC_DMA_RX2:
 	case LPASS_CDC_DMA_TX2:
 	case LPASS_CDC_DMA_VA_TX2:
+	case LPASS_CDC_DMA_WSA_RX2:
+	case LPASS_CDC_DMA_WSA_TX2:
 		ret = LPASS_CDC_DMA_INTERFACE3;
 		break;
 	case LPASS_CDC_DMA_RX3:
 	case LPASS_CDC_DMA_TX3:
 	case LPASS_CDC_DMA_VA_TX3:
+	case LPASS_CDC_DMA_WSA_RX3:
+	case LPASS_CDC_DMA_WSA_TX3:
 		ret = LPASS_CDC_DMA_INTERFACE4;
 		break;
 	case LPASS_CDC_DMA_RX4:
 	case LPASS_CDC_DMA_TX4:
 	case LPASS_CDC_DMA_VA_TX4:
+	case LPASS_CDC_DMA_WSA_RX4:
+	case LPASS_CDC_DMA_WSA_TX4:
 		ret = LPASS_CDC_DMA_INTERFACE5;
 		break;
 	case LPASS_CDC_DMA_RX5:
 	case LPASS_CDC_DMA_TX5:
 	case LPASS_CDC_DMA_VA_TX5:
+	case LPASS_CDC_DMA_WSA_RX5:
+	case LPASS_CDC_DMA_WSA_TX5:
 		ret = LPASS_CDC_DMA_INTERFACE6;
 		break;
 	case LPASS_CDC_DMA_RX6:
 	case LPASS_CDC_DMA_TX6:
 	case LPASS_CDC_DMA_VA_TX6:
+	case LPASS_CDC_DMA_WSA_RX6:
+	case LPASS_CDC_DMA_WSA_TX6:
 		ret = LPASS_CDC_DMA_INTERFACE7;
 		break;
 	case LPASS_CDC_DMA_RX7:
 	case LPASS_CDC_DMA_TX7:
 	case LPASS_CDC_DMA_VA_TX7:
+	case LPASS_CDC_DMA_WSA_RX7:
+	case LPASS_CDC_DMA_WSA_TX7:
 		ret = LPASS_CDC_DMA_INTERFACE8;
 		break;
 	case LPASS_CDC_DMA_RX8:
 	case LPASS_CDC_DMA_TX8:
 	case LPASS_CDC_DMA_VA_TX8:
+	case LPASS_CDC_DMA_WSA_RX8:
+	case LPASS_CDC_DMA_WSA_TX8:
 		ret = LPASS_CDC_DMA_INTERFACE9;
 		break;
 	case LPASS_CDC_DMA_RX9:
+	case LPASS_CDC_DMA_WSA_RX9:
 		ret  = LPASS_CDC_DMA_INTERFACE10;
 		break;
 	default:
@@ -184,6 +211,11 @@ static int lpass_cdc_dma_daiops_startup(struct snd_pcm_substream *substream,
 		clk_set_rate(drvdata->va_mem0, CODEC_MEM_HZ_NORMAL);
 		clk_prepare_enable(drvdata->va_mem0);
 		break;
+	case LPASS_CDC_DMA_WSA_RX0 ... LPASS_CDC_DMA_WSA_RX9:
+	case LPASS_CDC_DMA_WSA_TX0 ... LPASS_CDC_DMA_WSA_TX8:
+		clk_set_rate(drvdata->codec_mem1, CODEC_MEM_HZ_NORMAL);
+		clk_prepare_enable(drvdata->codec_mem1);
+		break;
 	default:
 		dev_err(soc_runtime->dev, "%s: invalid  interface: %d\n", __func__, dai->id);
 		break;
@@ -205,6 +237,10 @@ static void lpass_cdc_dma_daiops_shutdown(struct snd_pcm_substream *substream,
 	case LPASS_CDC_DMA_VA_TX0 ... LPASS_CDC_DMA_VA_TX0:
 		clk_disable_unprepare(drvdata->va_mem0);
 		break;
+	case LPASS_CDC_DMA_WSA_RX0 ... LPASS_CDC_DMA_WSA_RX9:
+	case LPASS_CDC_DMA_WSA_TX0 ... LPASS_CDC_DMA_WSA_TX8:
+		clk_disable_unprepare(drvdata->codec_mem1);
+		break;
 	default:
 		dev_err(soc_runtime->dev, "%s: invalid  interface: %d\n", __func__, dai->id);
 		break;

-- 
2.34.1

