Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666583;
	b=CeKuU4GAhQ+s7XWxGY/KCFteprDRiVieM+/82IPS74OrnDSCPE0ExGrYMc9gf/MYSvN7
	 Rw0+lPl3Yss2ZfuQjB5HcGGQauJmcyeABwGMqQF0pdryxwBeJtve33KIC/hzxIlq/DpQ8
	 8UdW5yx83lx/+ibA+ZyZvGaxTIO/bVgXwglybXxBIjIGZchUCHL1ZWszAkLvMtK2PyBBM
	 Tk4BBgXpnbVwV3C1GqulQgpDoU86LBFONG8toq/4au20EJdNDZaDnQfBVySxznGCGtxbm
	 hJuxsUYTqPRfn8kwl4av2EuqpUZatLS3EffuEJtanf5JxzlCFKjtNef1z78jNxxWA+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666583;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hmPRH8GSeRM1yvb9/D/H9ohkjIMe53MsvIzNenB5J9o=;
	b=btNlssaqDDJtcJxeTN5Gm5HCwDL8JfAEcwSfMXFb9kAMwAIZHU/wtORN/dTiLpyP9p2i
	 RbYpD6kpwJtAPJNZBDkEEDqWPbMigtKAaDRMGlAxWNuhN4WvCZVNJ8jmYg1SlNBaD8PE+
	 KXp1R1Bp96i27xGIO1Wk56dR3h8HfXQNkvKwapI1UQjxjgkmJ2YHDGN8jQojQyRdwG7m/
	 tk0EqN51lLydz6Ff1CxQc8UsWcXX3/4qBfTuPdb4b7vvmgvWH5VxgdV0FHjfwoZH9dcwj
	 En3nujWm6EU63mRncv5uRg0bMkIr6gaOpta5enM0xSL8S84e5cqdrrLNpoMb2XVVvUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pQ9Ke0FC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XinSvgjZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A865360A2600
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 18:03:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A865360A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pQ9Ke0FC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XinSvgjZ
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GVMK33694638
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 18:03:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hmPRH8GSeRM1yvb9/D/H9ohkjIMe53MsvIzNenB5J9o=; b=pQ9Ke0FCrtNIY4N5
	Unp5BVpG4VlV2qK90lqDhul/pzz/1uuN9CLcTPm0z8hGAhN+mQoSq2i6qW/uaAL4
	YI0oBXkXnnsPXBXoxRJavgi8WjFxQ7ECq9x3SzzXIjbwtHobdTrjZe6m6b2xcbGG
	+bbwRcTnDHSJWwsPfnH6yg8+u2KfV+9rv0dDnTMb+um7cPixbZiRjSRtjY/TAOkk
	Fp03K/zrs6SQcI4YNXajxTO55NBYGIWao8S5+hSM5qGetxuZkCv/lvOsTTN1rLzP
	1k2HbiK8C5V2Rt1i3pYhQCh47UUVplof0DbCNDb2mCMRmRMeKL0VDEMxGFWdJMyT
	5ex3TQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtaua6he-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 18:03:01 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b40e7f4fa2so4786889a91.2
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 10:03:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796666580; x=1797271380; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hmPRH8GSeRM1yvb9/D/H9ohkjIMe53MsvIzNenB5J9o=;
        b=XinSvgjZp6JAuKx8tT265mLsdZvzukU2yImS+jApO2h199csKiyN5AP18lhhUGjRDM
         Onqz67OkiF41/lxqB4ej7wiPtYJyGCS1Nr8XAVa/Iz+YE4KAAm0O2F7QXYSqq57tGa/z
         3MqjkkrL+hyDhn0mBUkjsOBPPznfegSBR+yxlQDeH51FcKeQMrzMXWWideDPYS8gyTNI
         9+FnvjbrJMxs7t7EYtNNVu+Nh3kWTse3i2x6EOS/NTvdmHaqozcfNoP6vyi+H9iKrxfh
         ZuwKq8+qIWrFmqM4m44gHnAcgqJkHxDvndhyxS59DbkKI9r8VH5F8RJrC0QwFPO7Hpah
         p/xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796666580; x=1797271380;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hmPRH8GSeRM1yvb9/D/H9ohkjIMe53MsvIzNenB5J9o=;
        b=xZ6kz4iirtGF9bwMyUcGRhO0I7vid09axrQgBUv3DPtKwxd3mmI4IsaMa/AaZlfKMm
         zTZ0AsksY9G/kn4tEgxga/bm2Olnvd8GcD9Ocylu5A/dQFH1oPfM47AI+PUURvp/FE68
         G5C+CwErNORuB7L1A+ZgM8Mck/in+2IpjP/3ZtoZGHL5QC9a6JpzuhktxgUeKp3Ljp97
         MJnQ6zSNjWMlwEdu+b8Cc3h8bYmSfKbANn3VuNUn/J8n4WMv5j7ei0g66858KIA6Mrkw
         xZU2fLIB5k9vgmCLtDdGnTLiWbkzxmMCXZYuGklnMSQVHRNPErnlb+WqHFtfRSlsft7A
         fMdg==
X-Forwarded-Encrypted: i=1; AL+hErEN4YhGsux8+ZQS88Xmj6QFmtaVbFuexsBj/0Cjoi+KJLpb/RIA/4S/SZeznYMpjNL4uqe/fBtBYutr@vger.kernel.org
X-Gm-Message-State: AB4q+uG9tmFESZEiw7/f59r5ODFrs08AgMfI8ZvEqL/7hijXLMZvb5/5
	gEemySoRtYVdPHBq2PX4Huzpr9uaM86phSOBOVG4k7G/mF2w7CLPnv8a4qGWB9Jyw0KTrwpa0JO
	mWLsi3kDcpTTTq5DLXiyNS00ZLp0qFLbD86nKDXfWjvtlVP4HKqfF9bqh2bx3kX6l
X-Gm-Gg: AZFdTZcDj1ZC20kU72+XDHtCXFHr0hdz0fKGn+C3xwg1cgtmXj2KFlmPkWLBsNpS0Wa
	k3+/PbbF6ibdQTq/Coy+MRGRWwfPDNAClywgyrGE3dDA6iIK2ZadBGo2qJpS0gm4IuH2aH5XaOv
	Xi55XghFP3HHPJym/JsTpsKvlALAPadFCQCz/I2KfCPzX9mtZcMiAgq4Upo8I/GJBvOduVzxnvn
	Tb5GFxxJfZV0O7NOLuNP8nT+QQKFlHTLgRyqYwQShRmn5LgaqCExVO4HoikBk6qLTjrlsTftgg6
	Va/IOEqH281Bl7On2tU2wHdjMht/HAPZfl7FX9cWgm8+ega2JKxlSqF9qF1T8Igu99J/C3eo56a
	8Wo8ZwJ9KT4o/MEwiCDGUc/28Fh9Xb6/eUmHrCPLyPv1JIDV4QypuPEQ4eJwtHahrNHONXeehke
	JxyOwrIyhZfA==
X-Received: by 2002:a17:90a:c88f:b0:3b5:29e:11a8 with SMTP id 98e67ed59e1d1-3b5e0553becmr10542144a91.8.1796666580058;
        Mon, 07 Dec 2026 10:03:00 -0800 (PST)
X-Received: by 2002:a17:90a:c88f:b0:3b5:29e:11a8 with SMTP id 98e67ed59e1d1-3b5e0553becmr10542113a91.8.1796666579501;
        Mon, 07 Dec 2026 10:02:59 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd40701sm314690a91.11.2026.12.07.10.02.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:02:59 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 23:31:47 +0530
Subject: [PATCH v9 9/9] ASoC: qcom: lpass: Add support for Hawi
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
Message-Id: <20261207-add_shikra_support-v9-9-0de030b0b6d0@oss.qualcomm.com>
References: <20261207-add_shikra_support-v9-0-0de030b0b6d0@oss.qualcomm.com>
In-Reply-To: <20261207-add_shikra_support-v9-0-0de030b0b6d0@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>, Krzysztof Kozlowski <krzk@kernel.org>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796666524; l=6157;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=bJRCZClajDKMLRr6LALO+5Yzd3SNvYrjHjv/XQJYpE0=;
 b=oQA4AfyaTS2BBTJwS0Ihjhpmkq8WO2lQNH4wVpGD0ioZuS6eP/prrAV6c+bytYYDDFQfoJpzo
 mJLYuNKJZ+qBOiHtdQYwHnY6uFpSfWZ65O83MCD3n6X9+9jYs0vCEus
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2MSBTYWx0ZWRfX9YDvOc42abzb
 NxQo0Gw5SAgjGDGDmjYQzN8z1o4LQxVOGSgjjCHf29oNWL/hx5ZWWIJdHy6gaTLjBDchAW6NB7j
 UWEphOXQ3/Uk3y+uC/WjbEiVyfuztQw=
X-Proofpoint-ORIG-GUID: JIqOOLg0pqZu0917x51TW_quUdZFxj3q
X-Proofpoint-GUID: JIqOOLg0pqZu0917x51TW_quUdZFxj3q
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b16f4d5 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=8Ji4m8gvLLuqn69EFJwA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2MSBTYWx0ZWRfX0XcwyCA4+wAU
 29n25x9BNKMzbHYwCVExj5EZYOorezVuj5YozMdJstsKWgzxXln6mUcPwqAh3VjUV9+tIPhqmku
 z7XHxFMCETnTvkGuMPq6x+kXeUGANTDuScUSO9C5lyYXRt6vIVE+EvxW8QAV1hD7bvMfYlxbTYr
 BOjJfxtehNm88Z9Y5NwDWpIh8kWg4/dZwvuKBmkrTVCrbq/KT50nTY3lO6F205YdGnvVwQUM5sp
 +JAG9gXAbPCbzlKDrqbKQB8uZP7P0r+cyWWNCFnME0gu8tkZx7UYgF8LAUIsXTWv0krgkTWdtLf
 +SDIQCEZ3O9UpQvfaIooPhgtkzHqaqxig9g3FfaB37+MruWLCtK016ho6L2Glkw7JAPgac+dlFs
 BHN9RdnyBZU1mVdY8q4MbUbElRDss50JFrgJ+6jx8NfhBw+oq9vHEvchrPFn7DM4Y9AKuD0Tb9M
 jq9TBU73n1/xUjDpUDw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070061

From: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>

Hawi and Maili use the LPASS codec v4.0, RX macro register layout
of LPASS codec v4.0 matches the v2.5+ layout, so reuse the existing
v2.5 register access helpers, controls, widgets and register defaults
for it. Unlike Shikra, Hawi does not require FS counter bypass or
adaptive filter blocks.

Add the "qcom,hawi-lpass-rx-macro" and "qcom,hawi-lpass-va-macro"
compatibles, both pointing at the sm8550 match data, so the version is
read back from the hardware at probe.

Enable the VA macro heartbeat pulse and the RX/VA macro LPR clocks on Hawi.

Signed-off-by: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
Reviewed-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Tested-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Reviewed-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Tested-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 sound/soc/codecs/lpass-rx-macro.c | 14 ++++++++++++++
 sound/soc/codecs/lpass-va-macro.c | 25 +++++++++++++++++++++++++
 2 files changed, 39 insertions(+)

diff --git a/sound/soc/codecs/lpass-rx-macro.c b/sound/soc/codecs/lpass-rx-macro.c
index cdfa87eac1b5..ded0cb1c2dfb 100644
--- a/sound/soc/codecs/lpass-rx-macro.c
+++ b/sound/soc/codecs/lpass-rx-macro.c
@@ -665,6 +665,7 @@ struct rx_macro {
 	struct clk *mclk;
 	struct clk *npl;
 	struct clk *macro;
+	struct clk *lpr;
 	struct clk *dcodec;
 	struct clk *fsgen;
 	struct clk_hw hw;
@@ -677,6 +678,7 @@ static void rx_macro_disable_clocks(struct rx_macro *rx)
 	clk_disable_unprepare(rx->npl);
 	clk_disable_unprepare(rx->mclk);
 	clk_disable_unprepare(rx->dcodec);
+	clk_disable_unprepare(rx->lpr);
 	clk_disable_unprepare(rx->macro);
 }
 
@@ -688,6 +690,10 @@ static int rx_macro_enable_clocks(struct rx_macro *rx)
 	if (ret)
 		return ret;
 
+	ret = clk_prepare_enable(rx->lpr);
+	if (ret)
+		goto err_lpr;
+
 	ret = clk_prepare_enable(rx->dcodec);
 	if (ret)
 		goto err_dcodec;
@@ -713,6 +719,8 @@ static int rx_macro_enable_clocks(struct rx_macro *rx)
 err_mclk:
 	clk_disable_unprepare(rx->dcodec);
 err_dcodec:
+	clk_disable_unprepare(rx->lpr);
+err_lpr:
 	clk_disable_unprepare(rx->macro);
 
 	return ret;
@@ -3843,6 +3851,10 @@ static int rx_macro_probe(struct platform_device *pdev)
 	if (IS_ERR(rx->macro))
 		return dev_err_probe(dev, PTR_ERR(rx->macro), "unable to get macro clock\n");
 
+	rx->lpr = devm_clk_get_optional(dev, "lpr");
+	if (IS_ERR(rx->lpr))
+		return dev_err_probe(dev, PTR_ERR(rx->lpr), "unable to get lpr clock\n");
+
 	rx->dcodec = devm_clk_get_optional(dev, "dcodec");
 	if (IS_ERR(rx->dcodec))
 		return dev_err_probe(dev, PTR_ERR(rx->dcodec), "unable to get dcodec clock\n");
@@ -4000,6 +4012,8 @@ static const struct of_device_id rx_macro_dt_match[] = {
 		.data = (void *)LPASS_MACRO_FLAG_HAS_NPL_CLOCK,
 	}, {
 		.compatible = "qcom,sm8550-lpass-rx-macro",
+	}, {
+		.compatible = "qcom,hawi-lpass-rx-macro",
 	}, {
 		.compatible = "qcom,sc8280xp-lpass-rx-macro",
 		.data = (void *)LPASS_MACRO_FLAG_HAS_NPL_CLOCK,
diff --git a/sound/soc/codecs/lpass-va-macro.c b/sound/soc/codecs/lpass-va-macro.c
index 75944b5c1e95..ee279a21afe1 100644
--- a/sound/soc/codecs/lpass-va-macro.c
+++ b/sound/soc/codecs/lpass-va-macro.c
@@ -266,7 +266,9 @@ struct va_macro {
 	struct clk *mclk;
 	struct clk *npl;
 	struct clk *macro;
+	struct clk *lpr;
 	struct clk *dcodec;
+	struct clk *hb;
 	struct clk *fsgen;
 	struct clk_hw hw;
 	struct lpass_macro *pds;
@@ -315,8 +317,10 @@ static const struct va_macro_data sm8550_va_data = {
 static void va_macro_disable_clocks(struct va_macro *va)
 {
 	clk_disable_unprepare(va->npl);
+	clk_disable_unprepare(va->hb);
 	clk_disable_unprepare(va->mclk);
 	clk_disable_unprepare(va->dcodec);
+	clk_disable_unprepare(va->lpr);
 	clk_disable_unprepare(va->macro);
 }
 
@@ -328,6 +332,10 @@ static int va_macro_enable_clocks(struct va_macro *va)
 	if (ret)
 		return ret;
 
+	ret = clk_prepare_enable(va->lpr);
+	if (ret)
+		goto err_lpr;
+
 	ret = clk_prepare_enable(va->dcodec);
 	if (ret)
 		goto err_dcodec;
@@ -336,6 +344,10 @@ static int va_macro_enable_clocks(struct va_macro *va)
 	if (ret)
 		goto err_mclk;
 
+	ret = clk_prepare_enable(va->hb);
+	if (ret)
+		goto err_hb;
+
 	ret = clk_prepare_enable(va->npl);
 	if (ret)
 		goto err_npl;
@@ -343,10 +355,14 @@ static int va_macro_enable_clocks(struct va_macro *va)
 	return 0;
 
 err_npl:
+	clk_disable_unprepare(va->hb);
+err_hb:
 	clk_disable_unprepare(va->mclk);
 err_mclk:
 	clk_disable_unprepare(va->dcodec);
 err_dcodec:
+	clk_disable_unprepare(va->lpr);
+err_lpr:
 	clk_disable_unprepare(va->macro);
 
 	return ret;
@@ -2032,10 +2048,18 @@ static int va_macro_probe(struct platform_device *pdev)
 	if (IS_ERR(va->macro))
 		return dev_err_probe(dev, PTR_ERR(va->macro), "unable to get macro clock\n");
 
+	va->lpr = devm_clk_get_optional(dev, "lpr");
+	if (IS_ERR(va->lpr))
+		return dev_err_probe(dev, PTR_ERR(va->lpr), "unable to get lpr clock\n");
+
 	va->dcodec = devm_clk_get_optional(dev, "dcodec");
 	if (IS_ERR(va->dcodec))
 		return dev_err_probe(dev, PTR_ERR(va->dcodec), "unable to get dcodec clock\n");
 
+	va->hb = devm_clk_get_optional(dev, "heartbeatpulse");
+	if (IS_ERR(va->hb))
+		return dev_err_probe(dev, PTR_ERR(va->hb), "unable to get heartbeatpulse clock\n");
+
 	va->mclk = devm_clk_get(dev, "mclk");
 	if (IS_ERR(va->mclk))
 		return dev_err_probe(dev, PTR_ERR(va->mclk), "unable to get mclk clock\n");
@@ -2223,6 +2247,7 @@ static const struct of_device_id va_macro_dt_match[] = {
 	{ .compatible = "qcom,sm8250-lpass-va-macro", .data = &sm8250_va_data },
 	{ .compatible = "qcom,sm8450-lpass-va-macro", .data = &sm8450_va_data },
 	{ .compatible = "qcom,sm8550-lpass-va-macro", .data = &sm8550_va_data },
+	{ .compatible = "qcom,hawi-lpass-va-macro", .data = &sm8550_va_data },
 	{ .compatible = "qcom,sc8280xp-lpass-va-macro", .data = &sm8450_va_data },
 	{ .compatible = "qcom,shikra-lpass-va-macro", .data = &shikra_va_data },
 	{}

-- 
2.34.1

