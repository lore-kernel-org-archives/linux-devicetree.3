Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796771764;
	b=TxvO4PEz3mfZJYcf0x3SRqljtPfullstqtplS0KDC4TXwnI+WaqtDYPNpXu+s0aGElcC
	 je68dqO0QICQ4mZVvRsjbqeHuYxCUaW5+cdksRwSpaPV8496NcBnxQl6LIlAW026GXRFw
	 MeIGsS3UdOT95Zj5tK8v5SLYinaoC+XbXJ8pcn5USGfZIJdOj32pGjunZpNekt/6vjpcv
	 uxVl5ODCpkDPgAQPPpx5sgDy5yrrgpPqrhZs7L0CTQrVJE1zEtFcdKNfEyIBAALYfHsVU
	 tcw5aNufkr+cb8GcGLidW9AE+KWO/0zeRGb80fAT1wo3iJfDkw6rjohP4/BX0ltj72w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796771764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=B4/M5o5aiKZ2A+JUUwD40reUsqocl+zKuNspSiDfbmM=;
	b=fFpfmkMzOd10tkbLWmCg2QfVziX5ortvrkwBlqcTfBi9k7Iy3c69BJao4jY+qdRIXsOU
	 SYAg6sDm5vG85RuF1NkxXdxoOOqg284kr1mJpCa11w7bF15CUWYsRyDYpT2obUsiyUOWh
	 2unPc6JXqgBQhk9hfxgL3/ls8v46Ga8oerZ5NxMRi2PpsJ5MRMYhBNRG623WfycbibnzT
	 Ww9mdN0SlbipzeyxEUFvJwhu9gzysNMJKPG7RJMK76l1kALYBUksAD6ZZMPupye4JQoEF
	 6cKizf2u6GjXx/5EkYjgVgx4bFaw0e1gW7itPG9g4sra/SKJmciWk/GgXhsE2B/hmyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KGPGZh9x;
	arc=none smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6FA5606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 23:16:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6FA5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KGPGZh9x
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3aff61583c8so291411fa.2
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 15:16:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796771762; x=1797376562; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=B4/M5o5aiKZ2A+JUUwD40reUsqocl+zKuNspSiDfbmM=;
        b=KGPGZh9x3h1cnQp/B+/w6vfXUcZu1b5yfCEHsp/keifM4XxBKlqdgoJYmUdL3IWSRu
         CCXRsEbfsP8utURdA1+Yj40L9FtLpUcxMX2iht+Qo2rZ2kgZznaGAUOkNlAiwrzAOcAi
         ARWAy1OnbWAXC7rmtl3qPlgaa7eTvDwzMMO30o2BHx3lWj3l1Gpb4HFGmksUaiwPSElJ
         3iPbRiL/IXX5JHhD38/vIAHuIhvQoplouhKwBj1dBkQtRnvvVBsjmXqFlumJQAxiHkoe
         In89PsQbvVGatX2CLh4QH4emCSGBamOT/WSzhNBrwT9uBNdWuH7gW73hvQGlhbTVMTBT
         PBcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796771762; x=1797376562;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B4/M5o5aiKZ2A+JUUwD40reUsqocl+zKuNspSiDfbmM=;
        b=Yec8POtD1RQAZqPHVwS3nHAkTtSuJ08VVGhL+YF6mAJMIyQ4i56UzmUGfxFZ2sMWTs
         H6GiRqySyJWta+5Vc34Ve87iyBA8AM5nD4kBY3KJTXkFLeGDaxGm+k41k4jsDMctgoq8
         kqCSql+dgSBk59WIyoKq9nd/z7TUSnrqb/EbnDzw+5nHzA5jjhK9BaZGOnZPmAs/2CTU
         QjlqOTqhD5cs0DqscS8DNRTOMWZQgNsWj4R586g06yPu1tU3nSsIWtgOmEX2VkfvGAsd
         lNfkDyub1p2o+5hTgApfCoYqQAdy1ocDf6xKNEghj+uZVixgQAso29amTsYsAWYoCbi7
         lksA==
X-Forwarded-Encrypted: i=1; AL+hErGud6P9vIn6GC2SbQac8EtI0tGODzvrTkmNM5t+uCz6DORhsSyqhqWCISo7JGNDIIdct7NIoTHbkKfd@vger.kernel.org
X-Gm-Message-State: AB4q+uHmMpdQ+mtIilxvA/31jC+0tu7YgVeAoGStbcrxDJPcO3LUyFH6
	qqF2HdR5PAVEqTDp5zFB8hYjCOc0B8nuCGoZV/UZAqMiNMG5BmjHHMHeY5Qm88Hx11c=
X-Gm-Gg: AZFdTZdul0o4VrD5WuYd6yF92HcrtWUZZFGdzU7I3cbnJSWOFwqvw8IF3r1IkGqT0Wf
	Z+4RgtBZEK91Q0XhgiN3UyD2KLKgSseP4snrxCbQH3epyu0U/VNfuRzd6jhiTEpeE7R1F4+RG/s
	RR0yGhPfsAwUWiPY2LGUEk5Zz7htU8jYPDjzC9S9xe0O8FpqTwKE4M1Zq3tRnW/PwGAHoiCbJk+
	QfTuTjYO906GsgKxjd9UK0B3MKTUtVhY2ptVKmSszeCEmMERe0iB4MM1xj+Sb0jhJyIk8aXlDiS
	LzrUHobY05Mc162hDJP0Vj7QQhNqWPp52HGmosgfNaNfjFZRORRHoYdMB4wyPl49GlqPcgAFOjM
	8hx6Qg/69jHLZ3UzzPwhtoWjptgqyO9uV9D1+gJaMxqG/AjsZ7D0jPUX74XMw6veHC2YdFmf83F
	RWo3X6RKap8z0o6JeMWTYEUH8QaXqXfWff3hV8FvVy3qaP6AwIir7hvWon0vfHM3daPAbRFc2Rh
	nvhDi4o8BfmYiXVT+KGDfewom9jvRR1FR81VsJm/lor2SM42wlIdCelyh9v3zQL3JSprsLoq2TP
	M7+ewzEgeTxthqHKrdN8VahiJWvtbno78N+JALI0vGPY0CX8vft8k1x2D3lGwQ6Rms6X7GfDXId
	3sGJQWQ==
X-Received: by 2002:a05:6512:b9b:b0:5c1:7a17:6f69 with SMTP id 2adb3069b0e04-5c3b4bec044mr251136e87.6.1796771762029;
        Tue, 08 Dec 2026 15:16:02 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b45964c3sm204140e87.29.2026.12.08.15.16.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 15:16:01 -0800 (PST)
Message-ID: <063dcfe3-3dd6-427c-8754-78c7aece3e8a@linaro.org>
Date: Wed, 9 Dec 2026 01:16:01 +0200
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 07/10] arm64: dts: qcom: purwa: Add camss node
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-7-dd77cb623734@oss.qualcomm.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261208-hamoa_evk-v4-7-dd77cb623734@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/8/26 12:23, Wenmeng Liu wrote:
> Add node for the X1P42100 camera subsystem.
> 
> The X1P42100 CAMSS is a cut-down variant of the X1E80100 (Hamoa)
> CAMSS. Compared to X1E80100 it has:
> - 2 x CSIPHY (CSIPHY0 and CSIPHY4) instead of 4

CSIPHYs 0-5 clocks are found in the camcc-x1p42100.c driver,
please confirm that there is just two CSIPHYs on the Purwa SoC.

However X1E80100 CAMCC also provides 6 CSIPHY clocks...

> - 1 x IFE instead of 2
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
>   arch/arm64/boot/dts/qcom/purwa.dtsi | 103 ++++++++++++++++++++++++++++++++++++
>   1 file changed, 103 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/purwa.dtsi b/arch/arm64/boot/dts/qcom/purwa.dtsi
> index 4348dd3d1dc5909ed16fc8963c2ecdf90f9f05a3..1f37512cef5cef0b1dd94350a42a11481e40cc89 100644
> --- a/arch/arm64/boot/dts/qcom/purwa.dtsi
> +++ b/arch/arm64/boot/dts/qcom/purwa.dtsi
> @@ -9,6 +9,9 @@
>   #include <dt-bindings/clock/qcom,x1p42100-videocc.h>
>   
>   /delete-node/ &bwmon_cluster0;
> +/delete-node/ &camss_csiphy1_in_port;
> +/delete-node/ &camss_csiphy2_in_port;
> +/delete-node/ &camss_csiphy4_in_port;
>   /delete-node/ &cluster_pd2;
>   /delete-node/ &cpu_map_cluster2;
>   /delete-node/ &cpu8;
> @@ -19,6 +22,8 @@
>   /delete-node/ &cpu_pd9;
>   /delete-node/ &cpu_pd10;
>   /delete-node/ &cpu_pd11;
> +/delete-node/ &csiphy1;
> +/delete-node/ &csiphy2;
>   /delete-node/ &gpu_opp_table;
>   /delete-node/ &gpu_speed_bin;
>   /delete-node/ &iris_opp_table;
> @@ -39,6 +44,104 @@
>   /delete-node/ &thermal_gpuss_6;
>   /delete-node/ &thermal_gpuss_7;
>   
> +&camss {

There is no good reason to keep the Hamoa CAMSS device tree node and
then completely rewrite it.

Basically the single inherited property is status = "disabled";

Please delete &camss node and write the new one for Purwa, also it
will give much better description of camss_csiphyX_in_port nodes.

> +	compatible = "qcom,x1p42100-camss";
> +
> +	reg = <0 0x0acb7000 0 0x2000>,
> +	      <0 0x0acb9000 0 0x2000>,
> +	      <0 0x0acbb000 0 0x2000>,
> +	      <0 0x0acc6000 0 0x1000>,
> +	      <0 0x0acca000 0 0x1000>,
> +	      <0 0x0acb6000 0 0x1000>,
> +	      <0 0x0acf6000 0 0x1000>,
> +	      <0 0x0acf7000 0 0x1000>,
> +	      <0 0x0acf8000 0 0x1000>,
> +	      <0 0x0ac62000 0 0xf000>,
> +	      <0 0x0acc7000 0 0x1000>,
> +	      <0 0x0accb000 0 0x1000>;
> +	reg-names = "csid0",
> +		    "csid1",
> +		    "csid2",
> +		    "csid_lite0",
> +		    "csid_lite1",
> +		    "csid_wrapper",
> +		    "csitpg0",
> +		    "csitpg1",
> +		    "csitpg2",
> +		    "vfe0",

One IFE, but 3 CSID I/O regions, that's odd...

Does it make sense to remove the unused (and never tested?) CSIDs
from the scheme?

> +		    "vfe_lite0",
> +		    "vfe_lite1";
> +
> +	interrupts = <GIC_SPI 464 IRQ_TYPE_EDGE_RISING>,
> +		     <GIC_SPI 466 IRQ_TYPE_EDGE_RISING>,
> +		     <GIC_SPI 431 IRQ_TYPE_EDGE_RISING>,
> +		     <GIC_SPI 468 IRQ_TYPE_EDGE_RISING>,
> +		     <GIC_SPI 359 IRQ_TYPE_EDGE_RISING>,
> +		     <GIC_SPI 465 IRQ_TYPE_EDGE_RISING>,
> +		     <GIC_SPI 469 IRQ_TYPE_EDGE_RISING>,
> +		     <GIC_SPI 360 IRQ_TYPE_EDGE_RISING>;
> +	interrupt-names = "csid0",
> +			  "csid1",
> +			  "csid2",

Same comment as above.

> +			  "csid_lite0",
> +			  "csid_lite1",
> +			  "vfe0",
> +			  "vfe_lite0",
> +			  "vfe_lite1";
> +
> +	clocks = <&camcc CAM_CC_CAMNOC_AXI_RT_CLK>,
> +		 <&camcc CAM_CC_CPAS_AHB_CLK>,
> +		 <&camcc CAM_CC_CPAS_FAST_AHB_CLK>,
> +		 <&camcc CAM_CC_CPAS_IFE_0_CLK>,
> +		 <&camcc CAM_CC_CPAS_IFE_LITE_CLK>,
> +		 <&camcc CAM_CC_CSID_CLK>,
> +		 <&camcc CAM_CC_CSID_CSIPHY_RX_CLK>,
> +		 <&gcc GCC_CAMERA_HF_AXI_CLK>,
> +		 <&camcc CAM_CC_IFE_0_CLK>,
> +		 <&camcc CAM_CC_IFE_0_FAST_AHB_CLK>,
> +		 <&camcc CAM_CC_IFE_LITE_CLK>,
> +		 <&camcc CAM_CC_IFE_LITE_AHB_CLK>,
> +		 <&camcc CAM_CC_IFE_LITE_CPHY_RX_CLK>,
> +		 <&camcc CAM_CC_IFE_LITE_CSID_CLK>;
> +	clock-names = "camnoc_rt_axi",
> +		      "cpas_ahb",
> +		      "cpas_fast_ahb",
> +		      "cpas_vfe0",
> +		      "cpas_vfe_lite",
> +		      "csid",
> +		      "csid_csiphy_rx",
> +		      "gcc_axi_hf",
> +		      "vfe0",
> +		      "vfe0_fast_ahb",
> +		      "vfe_lite",
> +		      "vfe_lite_ahb",
> +		      "vfe_lite_cphy_rx",
> +		      "vfe_lite_csid";
> +
> +	interconnects = <&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ACTIVE_ONLY
> +			 &config_noc SLAVE_CAMERA_CFG QCOM_ICC_TAG_ACTIVE_ONLY>,
> +			<&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
> +			 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
> +	interconnect-names = "ahb",
> +			     "hf_mnoc";
> +
> +	iommus = <&apps_smmu 0x800 0x60>,
> +		 <&apps_smmu 0x820 0x60>;
> +
> +	power-domains = <&camcc CAM_CC_IFE_0_GDSC>,
> +			<&camcc CAM_CC_TITAN_TOP_GDSC>;
> +	power-domain-names = "ife0",
> +			     "top";
> +
> +	status = "disabled";
> +
> +	ports {
> +		camss_csiphy4_in_port: port@1 {
> +			reg = <1>;
> +		};
> +	};
> +};
> +
>   &camcc {
>   	compatible = "qcom,x1p42100-camcc";
>   };
> 

-- 
Best wishes,
Vladimir
