Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074283;
	b=LTmbqEdBE4g+O01dz6cy7c1SOOSlJAqYGzQ9mlh0fTmGIlBj1of63vtvaL8hs4p7btWZ
	 FEHSSGacWyofZdAR+Nv/HHmUmxJaCy4ou8ltK6viqYu8c5X1p4atxnjQfx4nmcJU1QuKl
	 AccWC4hGRz8MIdepFWYQjH7sWfzyVbgpzQANb7OWYbDAJHYdAi8plpPeCuIybxrfwnUru
	 3igpwZjsYTntLatBIdfs2Fe0/6rYuJoDUypY0h0Yu2C9+L4oaa4BHh46ZfEiIH6xhA8I8
	 WAYhQyqcWwlrRVxusHcnW9TYlWsewNUM0HO4CtRDhMm3l/Lph2UvujYW/V8rRm35eEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074283;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=velsq08VClgH5lcCcZjCwZug1FT2eReGHTEJSy0zmSw=;
	b=Sj7mzqvZ1FKs8aoRTreavJJz1zqfkcMx+RSiYo4MG6o7dvd58o+zpbl3o4tLHJwfdjzi
	 L3HOcIydZvaCwvjvDtoHr69pv6lOn24mhnWepjhewoIEdWTemJA8sVUfExlq6roxocHLD
	 40BthjjMIs2x0WicLDXrIdImOEg4ALGxxG0Ts8F7Aye3up0mYCDOcIWp832NqTD0HX+Ns
	 qu1TRe/dschx/O040eWr9jMLI8qIVrxY4onf8K/h5xfC6fO1S81ZkvArxeKeO2LbNGU+M
	 2kE9KUBQ+ihPmApqqEcbeJk7BkVJZGh1lDJnjllLBSeAFhn4zrD228S8aMTMIefZeqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IeS9IvEe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="SVL/kkZa";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F10A606A32A
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:31:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F10A606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IeS9IvEe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SVL/kkZa
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQRHR487246
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:31:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	velsq08VClgH5lcCcZjCwZug1FT2eReGHTEJSy0zmSw=; b=IeS9IvEe5vKRvCHO
	VAyYy19wf73oh+pOC28TRPNGzNuiZDmJgzdZ3hF/Tlj2ed3oNJhz/63CqwaA+jel
	PiKkFwyro78HufR7ym2tesTNPXlQoYgivq3aXy36We9w48nhMEmCEtvRi/A5u/9g
	2M1clsdu5QHynnFAEE2FwdtFQTPvGuwo6rv+JGHa0uKElIn+cOrekaRabNi9BpMg
	qZm0dL2Y++xtN9a8lxxQOIem5VPiop0CGSxD3wwTMWeBS7WkgF1IVbsVbFaoZIjH
	oxDPRMkZ/l7UUnpmqPQ1gr0gFoafGOBU0HG7qTASu2M658Y0+nLJgnuLbyC7QQp3
	RfJKKQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j97xyjftx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:31:22 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33713e5e6daso16387426eec.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 13:31:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796074282; x=1796679082; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=velsq08VClgH5lcCcZjCwZug1FT2eReGHTEJSy0zmSw=;
        b=SVL/kkZaISKH2pz7XrXvkuE1ISQkO1tgaMElkmbtY1hTQSPTNZm9iQlXQPFEARgB/R
         eTMlXpn4Czfwb8yK91I1EPP6Zph3tvrU4/M+un/16ScarcKENZ5kaxqWeMQpiRHZqdzI
         vN2SC5vpKl/e7ItsRKsMrqcw66o0Egnfxvu83yo//MnwF/6MRpWrdp9DTmosz28jBJbi
         tP7GxG+aIvGFDX7ITqky3CYoQh8ln6tgw59hOhOqAj66VnZZrrFoGgS9N7iMEIBkVjXA
         /BKeqp8Hxzo71XbWh8bWO0p2kjYr0FE4qYNO5L+Kip8pqrq8UQ5+CLGbrUWvCcgOGxmY
         9XWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796074282; x=1796679082;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=velsq08VClgH5lcCcZjCwZug1FT2eReGHTEJSy0zmSw=;
        b=TsfGjMKQZAWTXXz47HNEjPipSfScCl0ajE79KELSP+94oolnuNOF/ATCcyqH241sYs
         /MC3eJayXpuqt9JOA/Y2Vy/ROhiGSdrQXa0lc4EExJ5jtdhgbmaS0l8vnUCcwDlPCkOx
         Ilw9eAY3hGsBkUMSJFRti1MTHZ+jwDAw5IBiHOwNLwBTTaDeecHd0O1Cjz25T8RQFjQF
         Dtvr4oX4AIqjyYe46j2X5DvqzfaPb12VjUMoBwRKK2amVy6SeEMc/HX2Qz+4+Rwyf2ev
         OZyM5DIE+mLBza59f3PR7B//+4n/eXvKj8PYh5Zcdez5MmAQ/oQGI0QDaljPh260exqM
         glrg==
X-Forwarded-Encrypted: i=1; AL+hErH2J1Qyl+c7ayt+I4XIA7RXk4TGK4l+o05or6yMFkiii3fPlDHVY1Nb1IqnF2/xJYwhX2mRQ2Qdauv7@vger.kernel.org
X-Gm-Message-State: APuU4Z+9QQU4vagzFALdIFZbRCNHLYoLOliVwCs/7IPXJkzV6EeC5LqC
	YzSpiWK1a2S3ac5yPLUb9lAffAiELVosdCIMGhz0WbuaG9Ig1/mYDmDI4gsvV8FMNaGURwmcRrR
	nLcEoz9ytgXV3iH0GUrz7dPEUapHatJCEBHv8G8w/IVHvgx/c/fOi7FPffgakusbn
X-Gm-Gg: AZFdTZc9tfqyVI6D7/DzDmUyTsF91nN6aGjeU14+uCcFjgIKnRKb4T679n8hJEa+7rX
	1kGfkjyMBsUWGuV/EYQ8EZ2/n6H94swh8vNmy20CMc68Up2xlMRlFk5U0OxIPAlvDMBsV/ZRaFc
	7bo0ER1SUN4haWOn5bEXBBuO5QDYp407eB1/vx1kjRS628dMFpD311Wql+mUu1uNsqEtl+QHg4c
	pS8DBuV0gCzgK9bzKMLV7Myxf1f9V//xluBg8LxL/dnULzQ7mi6/TngzQNspXUXo01CVZ0TSBRt
	6Vh1gQ3uQmbk5a1QTOBvDbC3gcHUoE/1LcJgkj/ohiWK/k5YzfFeXiUBPdnepM9grobAF7bf9Yt
	NclOtugTVGpZ6z4D2N0fUd+GJ5G4PWnJbB1njiccrFTE6zQlKS7WIb5kqG9UtqULDILo5qJQ+HZ
	HU2RzrWsXG
X-Received: by 2002:a05:7300:f68e:b0:36d:4560:dd38 with SMTP id 5a478bee46e88-38571807cecmr31422001eec.37.1796074281919;
        Mon, 30 Nov 2026 13:31:21 -0800 (PST)
X-Received: by 2002:a05:7300:f68e:b0:36d:4560:dd38 with SMTP id 5a478bee46e88-38571807cecmr31421968eec.37.1796074281287;
        Mon, 30 Nov 2026 13:31:21 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm128672289eec.11.2026.11.30.13.31.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:31:20 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 03:00:36 +0530
Subject: [PATCH v4 3/5] ASoC: qcom: sc8280xp: Add shikra-cqm-evk compatible
 support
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
Message-Id: <20261201-shikra-machine-v4-3-5c7261806dae@oss.qualcomm.com>
References: <20261201-shikra-machine-v4-0-5c7261806dae@oss.qualcomm.com>
In-Reply-To: <20261201-shikra-machine-v4-0-5c7261806dae@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796074259; l=2016;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=uSR2qkDmf6vhsyeTagBIjumBgJ79tseTRDNMn6yC9ko=;
 b=6pjcKSeTL9/hLWsADU6V/tAZgang+8MBM2Pp//pvF97U1uG52YHBmNGjLnlJ8XzQqdJKkyBCR
 MnBE+X1GyPnD2coRJHyzJNB95cuYyjaawWqGPMtNksAJjbo92RcKswt
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX3mAmZ9BuNFcv
 t3EivAyEXEeOq59SEjxKwr/ZjGXwIl8yozOgtnJrqe8SvCLJPGOYUd+Yxd2neSW5rS0CGAwGIEL
 IerGJRQdqvvtoq916gNk4IfUZaIfbdyoUq2KFOoxkWksOalYC8ooqcoU0pNYLxm309/FzfNZBEx
 viZmbUAL6bGafyRGYK88ZtxytIW4XCXU2D3JoHqAVFS4C5c+bN6YcOxTzFmla1oYG2qfaesZpdb
 36fvJgQZDssCe4sMo58afTNwQypwF8cg6C8/9mTCv4sGK/5R4e+qzCFfUYPwZxnmRkw78mFXvy+
 fPebrR9V4dIM89PcB7KO7RvkAfyoodPm3H3y1gylpTQLdkOSbz3XPyZBZnVIwYUTrh2Osznir/E
 MmvU4XCXxtH6TETAJWA/KiFkLN/IUHrjU2LNkLE0/lKH3fP0ONyEfh/Yim0Ie9Iw4+AsS2SxLkt
 j552txske8MI8RkWFsg==
X-Proofpoint-ORIG-GUID: cidcCaVFNNVVkzHvsDTx1Qo132G4BhKT
X-Authority-Analysis: v=2.4 cv=PscG/AM3 c=1 sm=1 tr=0 ts=6b0deb2a cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=UZlGdQy-z1Bkd79u56wA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfXyKBwMyIHEe+8
 yOIXKhWOxnE/1v4TN13I8Wsmn9lTovZt+wkUHDK0dqSophj6kSllm9X4LGTFpb6XF8EFIkwJiqn
 HlYJfXnc3zjKTHvBUIQnENi+cZFmu70=
X-Proofpoint-GUID: cidcCaVFNNVVkzHvsDTx1Qo132G4BhKT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 impostorscore=0 adultscore=0
 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300086

From: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>

Add machine driver support for the Qualcomm Shikra CQM EVK board. The
Shikra CQM platform uses an I2S-based audio path with WSA885x
amplifiers and PM4125/Rouleur codec components.

Configure the CQM QAIF TDM speaker backend with DSP_A framing using
per-DAI board data.

Reviewed-by: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
Signed-off-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 sound/soc/qcom/sc8280xp.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/sound/soc/qcom/sc8280xp.c b/sound/soc/qcom/sc8280xp.c
index 889543daadf3..4beab1b0e6e8 100644
--- a/sound/soc/qcom/sc8280xp.c
+++ b/sound/soc/qcom/sc8280xp.c
@@ -734,6 +734,20 @@ static const struct qcom_snd_soc_common sc8280xp_priv_data = {
 	.wcd_jack = true,
 };
 
+static const struct qcom_snd_soc_common shikra_cqm_priv_data = {
+	.driver_name = "shikra",
+	.dapm_widgets = sc8280xp_dapm_widgets,
+	.num_dapm_widgets = ARRAY_SIZE(sc8280xp_dapm_widgets),
+	.wcd_jack = true,
+	SC8280XP_DAI_DATA({
+			.id = AIF_TDM_RX_2,
+			.cpu_dai_fmt = SND_SOC_DAIFMT_DSP_A | SND_SOC_DAIFMT_BP_FP,
+			.codec_sysclk_set = true,
+			.mi2s_bclk_enable = true,
+		}
+	),
+};
+
 static const struct qcom_snd_soc_common sm8450_priv_data = {
 	.driver_name = "sm8450",
 	.dapm_widgets = sc8280xp_dapm_widgets,
@@ -803,6 +817,7 @@ static const struct of_device_id snd_sc8280xp_dt_match[] = {
 	{ .compatible = "qcom,qcs9075-sndcard", .data = &qcs9100_priv_data },
 	{ .compatible = "qcom,qcs9100-sndcard", .data = &qcs9100_priv_data },
 	{ .compatible = "qcom,sc8280xp-sndcard", .data = &sc8280xp_priv_data },
+	{ .compatible = "qcom,shikra-cqm-sndcard", .data = &shikra_cqm_priv_data },
 	{ .compatible = "qcom,sm8450-sndcard", .data = &sm8450_priv_data },
 	{ .compatible = "qcom,sm8475-sndcard", .data = &sm8475_priv_data },
 	{ .compatible = "qcom,sm8550-sndcard", .data = &sm8550_priv_data },

-- 
2.34.1

