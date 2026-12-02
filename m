Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796208184;
	b=3nr7qnqUnJSiUQq1ME44geoUc/aeq3f4twGwQ4Z8uoArZXukyNYVs04hmlT6ggrzNApM
	 35LJyGvOiVYDfIrunSRisuyhOixuyZx8+Sule32cl0qod5/OiMq5wJ7o0h8QnTl4zN298
	 unOWLSWvHP21FD1w1b5hbs3Ipd9FhzEQ0aSdHA7aw3zu2BdJ0V9nOy2Z6Aczprs7izDsc
	 eUPDsoMWKr5eKllMBqFXsgwP7q1hUpT34kl0QORzUD6N4DHN1T4EY3lQI08dJy2Uig8Rf
	 uiX9SoHKGav3vPDWS/qmrskl6cMTBWpqAGqgE5yrsE/OGza3OSUO1r4Fuh1B+btd20g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796208184;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QLXSrJtksKFsxsSn5RkfvDf+iyVVqLvDlpGnF4z6GVI=;
	b=woLl/LwqIv2UN/Re7ciW1tzreDbiHwVotBKx77XzV8Q7MD43h3JtCrT5WxDaFXfedbIg
	 DtdqdO1tEJK19M7J2Xefm6FhMm4cfzQZ/8hw/Oa7lmfGhzta3yL6FCDAGl5fOJhoEL1UN
	 1xL1b6ubyxEs1HZaXjE+1iVeYKRv31SpEItYtEgEoHVl4aUu0nHheF8FyuIuAkuk6OA1Q
	 7p5SsiNFk5RlDjEZhtZ/cVFZWz2yz4PGtz9MzjVg9bv0Z+vduwUlprqQfsfEfFKCmaF8s
	 7kxbKol6LJyFrT6+/yboWaOTbpt8o777nqZs1472EUhJijQwJxzyvE034bX1Nl8ehQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I4OEEJaY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cjnDbE9a;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD393606A33B
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:43:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD393606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I4OEEJaY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cjnDbE9a
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p3o63576175
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 10:43:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QLXSrJtksKFsxsSn5RkfvDf+iyVVqLvDlpGnF4z6GVI=; b=I4OEEJaYW+7NJrJY
	i/Z4LRDsugZuBkgXxvJeEddmsSVJ9Cy/H9Hf4ZQrZCVvm/tHgBrI5oKxRo6yYlho
	BjEAos43IOcWYQtma9GJXg5bxT2SpIpsnQARvWQ6MBm/wn5Lil1Sqz9KIh7ZDD1R
	/xmFj+aZOCE+kN95/lq3lA8NwTjDEAHTUVA/xWsSg/2fve8wNF6DMVNYrK7OpYXk
	u8N/lrCIpBJp1Fd6I9R2ziakA88iV0rlC4JgvTTLboIlPJ9ZhftRkWXvRriTYcFF
	W4xMpR0llT2rq4LszJF6wyZuDcyGpXoxVoHf7tqeGFEBWZLGxwxLcwJKwrwVqG/7
	/cx4jA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3aj3h2v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 10:43:02 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9495f7e03b9so130607785a.2
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:43:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796208182; x=1796812982; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QLXSrJtksKFsxsSn5RkfvDf+iyVVqLvDlpGnF4z6GVI=;
        b=cjnDbE9aUdt307JgSxu5OxPYzZ9xSYy8OzUB2Kc8+ifGMefVUj4kNHCrni3Td+s/lv
         VzkIooAL36+d8u0skqPB2GsaE/8Qvt9xZWtS1p6qdfKKifuNQ19EuC6mB7B0wVPY4cI8
         /xfj2W6nVBSPggadSVx1IjkTKJAEqc/uQLjR1kj/a+a8QMwYylWc9COV8WjqxP63at4C
         BauLvXP8exBO7PV4BivTn5eq8WjfXRGbiRmUcWtJl/LnwspwcQE8kxbtfi/vFeG8xw7G
         7anMAEfzMSfBi3wpid237hpfctxdMLG3wOIaaGFSeLU/fDi/dp8ROVwt7pnag365HsKS
         ZNCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796208182; x=1796812982;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QLXSrJtksKFsxsSn5RkfvDf+iyVVqLvDlpGnF4z6GVI=;
        b=tb+64GeMKlGLgoqLUUF7gBSBG9qC1/PS7041ls60mj1oi0/xuggbVJ6gInQ8rLgMve
         cjZnWiF/VcLMCPFaci8BgavXteSFsdpWHxRciIIxTrFwuENDC/vtmPjUf24hxs0HQ23z
         ZllNnUi0SpykHsu1WK35cvOBui3VK8yQ3SD9AlLSZNo3sFA5TbbI/4KpNhgp0z0ZqxQK
         v09sAd+IOneurVlsDwQgKgU1qhctW+pfeodtzaIQjmEu9T0iZns1diJrpYSc2rr0uwiK
         bfNA3OmvsZgnBeWJ51097D/rMk6cxeUVytiefF+HVU2gTMb8fd3xGkYevVsj22Bo2c5k
         gckg==
X-Forwarded-Encrypted: i=1; AL+hErEFyBVqBoirxwaBLr1BUQuvLpnfxCYargCJVmBexX2uSelNY3BBiweP5Esn5lm+l+c3C3JZn5uC8FW+@vger.kernel.org
X-Gm-Message-State: APuU4Z+S3PFQbAOT3sRDUlXQv6eqZvjZIaBAtvhyGbLN4bdPbyBsuzeV
	1uM/y5F6NHZZeWuYII3DmftpU01pbbGpyhRQm0alyRS6gdEO0oepB2JNWfmZvtGk30Q+HctpoG+
	A6W2NKbQ7RHstVik9NoqvbneuwaMuEcImL/ITCzhzFyInT4f0nkPToIj5eqAjKYxn
X-Gm-Gg: AZFdTZfZQFpAKw9M7ddVc5ShTxLuw+R1y+vcJImoOh+lpQu1TWSZeobmlEAm1yY462W
	0VB58BOvnl5am1zid5cI6/0HySJH2oQY6NkUEaJKLmhKU1vU131SuXWNXeYS5PpUmRWFZuzud2n
	3VXEj0jbvtRufTV/OzDNvx7/vz4SLFpMU227aswGNZJ4cM+HAYoa9Pb9iokAdxoo+uJo3hNtiYO
	vtEPoLNd5XlOl8qDV8RHPnvORxXfuGH9DVk0PNrLUGNJDOow+DxGpXgeVGwb2FLNI+L0EjQy1xF
	llkEjIRR7twBMXUrmMI8FO7fuxDXN5wuPHsDcPUJLKoweEAQw8ySomqXkKteik6cDNMfU//QyzV
	N1X2g5+dPcflzFyq5EmHTcuQC2rxpbSJ+UTYG5ElI5J171A22alDRpUt89l58kcF0jSdx9g==
X-Received: by 2002:a05:620a:5408:20b0:949:ae35:480 with SMTP id af79cd13be357-949bab50fdbmr7052864485a.6.1796208181994;
        Wed, 02 Dec 2026 02:43:01 -0800 (PST)
X-Received: by 2002:a05:620a:5408:20b0:949:ae35:480 with SMTP id af79cd13be357-949bab50fdbmr7052859685a.6.1796208181386;
        Wed, 02 Dec 2026 02:43:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae66053sm1334874666b.19.2026.12.02.02.42.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 02:43:00 -0800 (PST)
Message-ID: <42a4b218-f55b-4e36-8ca5-efe534f4eba4@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 11:42:57 +0100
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
Subject: Re: [PATCH v4] arm64: dts: qcom: Add Microsoft Surface Laptop 8th
 Edition
To: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Pankaj Patil <pankaj.patil@oss.qualcomm.com>
Cc: Rajendra Nayak <rajendra.nayak@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261129-mahua-surface-laptop-v4-1-b6ceb31303fd@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261129-mahua-surface-laptop-v4-1-b6ceb31303fd@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y7xtIReN c=1 sm=1 tr=0 ts=6b0ff636 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=Q_VWtdgGr52IKfSHvuwA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: tuC_oTfYutCd1kiq1x5zCweiIGNtjW5x
X-Proofpoint-ORIG-GUID: tuC_oTfYutCd1kiq1x5zCweiIGNtjW5x
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MiBTYWx0ZWRfX7CSB5My4SeAh
 aYvXhih3l27vtQzwscqZfPFYFD831LnMkHs3meGfCg8t5HX5rAuqa6mSXZ+hvnHjZdZvicJnLmX
 nH+0G/P7Ft9TCxpLY03tMK5tBZg6Qrg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MiBTYWx0ZWRfXwftXPZRV0H8d
 Pzn3byCdP5aGpjjgv89M2LRTLfkmC/iz7yGh5snoM8Zntk5AMD8RHgV52vC8HwV6wKRqCuTCBAM
 Vlkuy6TXvnoZwTBQTxVnTM2EQrocXYqSS6zuHcj6eAQcJ6wC4HRV+bcBsRkrSqpYtSjJ93achM4
 uNSZH+Ltrr64MpGRabPsafdHg/QiHR5+cSc472h0vUyVjhk8h/3/oGJdKYbjGCR3j2bB2XepSZK
 wD8VUhlAIiuEPHsSYHXaCcwJoRfTfobRXMiVkTRzHvyW8hOYK0hb6oQGiaBNFvRB1HEFyZzvR5J
 LMJSfSbl48TtRexWkzpu1nH1l36yAQ09LUDjDa6a0oYUNOHWoxtwAH0XpHPDWuRANc1VajzyxgX
 kHqe8vseEaCx3VoSpGP+2i9vHELKpo+zFRwAhbAuy0s0L3SN/z5m0G50IaY6ne4UUsucTYndVnb
 24kzsmHyJcomu7I4EZA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 malwarescore=0 clxscore=1015 spamscore=0
 phishscore=0 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020042

On 11/30/26 7:58 AM, Gopikrishna Garmidi wrote:
> Add support for the Microsoft Surface Laptop 13.8" 8th Edition, which is
> built on the Mahua SoC. Most of the board follows the Qualcomm reference
> design. The keyboard, fan and platform profile sit behind the Surface
> Aggregator Module on uart22, same as on the Surface Laptop 7.
> 
> What works:
> - internal eDP panel (link capped at HBR, see below)
> - both USB-C ports, data and charging
> - USB multiport controller behind the two PTN3222 eUSB2 redrivers
> - Wi-Fi and Bluetooth (WCN7850)
> - speakers (2x WSA8845) and the two DMICs
> - NVMe
> - keyboard, fan and platform profile via SAM
> - touchpad and touchscreen (HID over I2C)
> - lid switch
> - GPU and GMU

[...]


> +	model = "Microsoft Surface Laptop 8th Edition (13.8 inch)";
> +	compatible = "microsoft,surface-laptop-8-13p8", "qcom,mahua";

An LLM flagged this discrepancy in the SSAM driver:

drivers/platform/surface/surface_aggregator_registry.c
521:    { .compatible = "microsoft,surface-laptop-8-13in", (void *)ssam_node_group_sl7 },

[...]

> +	sound {
> +		compatible = "qcom,glymur-sndcard";
> +		model = "Microsoft-Surface-Laptop-8-13p8";
> +		audio-routing = "SpkrLeft IN", "WSA WSA_SPK1 OUT",
> +				"SpkrRight IN", "WSA WSA_SPK2 OUT",
> +				"VA DMIC0", "vdd-micb",
> +				"VA DMIC1", "vdd-micb";
> +
> +		wsa-dai-link {
> +			link-name = "WSA Playback";
> +
> +			cpu {
> +				sound-dai = <&q6apmbedai WSA_CODEC_DMA_RX_0>;
> +			};
> +
> +			codec {

'co'dec < 'cp'u

and the link nodes should be sorted too

[...]

> +&rpmh_vregs_b_e0 {
> +	vreg_bob1_e0: bob1 {

Some of these regulators are needlessly redefined vs glymur-cob
+ the label diverges from there

[...]

> +&vreg_l7b0 {
> +	regulator-min-microvolt = <2790000>;
> +	regulator-max-microvolt = <2792000>;
> +};
> +
> +&vreg_l1c1 {
> +	regulator-min-microvolt = <832000>;
> +	regulator-max-microvolt = <832000>;
> +};

And most of these overrides are probably invalid (or neutered by
something else in the chain, as PHY voltages are preset for a SoC)
- see the consolidation commit

[...]


> +&tlmm {
> +	gpio-reserved-ranges = <4 4>,  /* EC TZ Secure I3C */
> +			       <10 2>, /* OOB UART */
> +			       <44 4>; /* Security SPI (TPM) */
> +
> +	edp_bl_en: edp-bl-en-state {
> +		pins = "gpio18";
> +		function = "gpio";
> +		drive-strength = <2>;
> +		bias-disable;
> +	};
> +
> +	edp_reg_en: edp-reg-en-state {
> +		pins = "gpio70";

Please keep the TLMM subnodes sorted by pin idx

Konrad
