Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666543;
	b=p59fzomM8L1eOliSqb6Zz2SmqC7mkkaXC9Q9xNYdqApA8j43ZX9vkUNKbgk7YKkZ1r+r
	 uL7oHCsoc5ByKDCxrVXIWQtVo2i6z2Qfsx8hX9MAkGJLoi9EwLqWSOxXTAjFDuKOauyw1
	 b0ck8J2+fVTHk000NVsYg4Zcl58VedRm0olQPDDpuieNWJKVZA37Nh55WUmCdXDGiJBPB
	 h+L2TuM0wVQXr7nktKSRm/7dqGf49D0uw6lEebVzXrSYLGjwsIIM6mV/AhCOawvQSJq28
	 2LSsbCGLP44DJl/RoD8i/i8c7ofCoxnY7yob/eW4EjDnkke2nFUnGaCX+ScCgzuYzWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666543;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sZ4oBtDLsDX9ai1W6JCyHZpcQ1z/HuSrf7ld5lZ+DGs=;
	b=O/EiThP4xsT8GATOZEGq90cbTzwU35F8T8oiXZRTVuK660TegHPzUQlpiiQuhH5EbNjs
	 o6VpoOvgZUHe7B/B4KWDUEWGpE/nZI5UA3fEC+OE/VJSNfPgHd0Xut9tHjvmNTRSgZKVS
	 rq3pgSqOIfw6xywwEIUD6alA3p2CD+JfBqaODRC9MEQmbJs7hAJWBVJkpS6R56725PQ3H
	 yjmLT+FVWCVJIZwdOQbioDyCgBahXQze7eA4dsJ1uuJsapqzmB3OmOkWfdACd9/94tAji
	 SOf1uXeQ0PkPnND5l8HnV81ukRG6Iq/F6/KWuLvJI/JT5QlR+OHyjfnBdqGUKa6dXDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OWgFm7r5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QK0wnYRX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E195C606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 18:02:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E195C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OWgFm7r5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QK0wnYRX
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GV6ck3215854
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 18:02:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sZ4oBtDLsDX9ai1W6JCyHZpcQ1z/HuSrf7ld5lZ+DGs=; b=OWgFm7r5HUKJheT3
	sfUoTuNcw8SA/UPVCRS+eLuvXQaB6CsZwdBG5bfRhIiWskRaqVKukPVuSqcFNrfV
	w4O8012OpbGPY2TpCQB2Gn6dwMVRb4FfZgrF87QbNjIS7qUVFic8FS0vovTdBlV4
	AJAVzHISJS1wPB9oRwh5+2o8hyT+ZhU86x1CLL0yVNfMOH4NUwtnEmBA8a+dT+LK
	i6WsbhmLn29ihhB8IcY8Ovd9IegugVxMUN/W9vYsCnvYSpE/VmKyIhJ+LB3qPeSt
	1caNDK0Lys+24doYYB3vdt1RXrjFmVi5Akpi/wP836ROl2fYjhQPc63qmvKL7iVm
	4JQSfg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdpk0u889-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 18:02:22 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b63224f15cso2693544a91.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 10:02:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796666541; x=1797271341; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sZ4oBtDLsDX9ai1W6JCyHZpcQ1z/HuSrf7ld5lZ+DGs=;
        b=QK0wnYRXt98FXWoKyia2l2KGJ+jik2SuUo16yZjn/fQlZWbW7hdSrChQQqWR4a+TZk
         IPrhLAIMCFfQVImyixO7bDfgGlXV1Zepw/2qvosWUw3LRIFuei9OpCOQRC2yrvcvYpHv
         1eCgiHDI8asU84ACSJXAl3ijzpZwa7eVIXe7cWiyQWfyqV5JUavTfG1G3Qbun7lO+1il
         0rFiUG5fQ4lEr2D93JpQTRt9wiZHD2H+iOGzLTFerry7o/l3q17Y++JV+ah6EdeMLAQS
         ZLvxSdRmLZCj6pfq9ArbJ+XlcbczgQeCQ+9uWPn746gov0e62e0gFdsKx8ZOk5RSzSKl
         nQ7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796666541; x=1797271341;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sZ4oBtDLsDX9ai1W6JCyHZpcQ1z/HuSrf7ld5lZ+DGs=;
        b=GBTe56h9BBHltMmbxiyuHcGz8qpBE9WuptuHOoMH3pa0FL2j9c17mUIoLOsIMSL96x
         m7VBJ80AHlMrhMf0cBeCy6VWgjc1G9tJrNrdGQFWtewO54P7E3a0/gEZ1H1IXoHIc/HB
         tHrpSizzvTl0w0Sn6iFCPE6M+3tS1gKS9XNIeNoX+xQ0MtG1fKO+1TKtlDD/e9g+0X6J
         wABMvQTfd3I3b/SrNf70jYKBQMqd3f7iO/MHnvpe5GwWn1C8x6Q6o3FLNvR8+n1fjj6Q
         aAEzL+U/iQCSLwAoOJbcDrqaal1ChDo2FDaDPspYIIfqvqdrRyQc43IDR/exL+Gwm8l7
         c+vg==
X-Forwarded-Encrypted: i=1; AL+hErHinzPO6H3NSIbv4h+9ObJ+gvF+U5GDh8hTbMg7AQ5QT3eGZxAG9NtLnU3mfgkmRX2FPQiZIstCLCbs@vger.kernel.org
X-Gm-Message-State: AB4q+uFqYVmG09356vzVXtLnW+YUJpFLc09dERovIeDPPUipGImhETO5
	aeXKWrNg67J38phc6h7aXSCqkm/B6QmSQJm5Jx8bYL0oZPGoL/4+WKi+DftP/7ZtXJh3jWk/+p5
	9sShuBFdIduPkmciOQC2qsrvvK2TWoHVKvJBjyxuD5rVUHr2GUS9Oop0rAmrHTBc7
X-Gm-Gg: AZFdTZdTJdYhjNhKLhdWaKR0lj75fJoMtLxArMWKSuRrtNR2OtyoFI6oDdDpk97N7cL
	AOiupLmDvNr6JOtfyXL13JXUBBMpAPIybVLxn4EIw2xk+MYP2qwf81nUQAVJlA9RuUki355fcsJ
	owwnmVqqx4Bzb1KVRU84pBliiOPcebrYFsTUbmg1Qx0YUmwJUIQxz3wZRVlahQSthy7e/7aNX+o
	uPrvO9AfAt1wBgC6cNKlJc+D9neJQBmRPTcTqoT8s/SAq2WBo2K0vIWJnhAtr0jEtFqwVX8HFxX
	PKZ8ZfC/bsIqQrJUN6M7s1Th6GLnsHVubrbofDwHB9Pcul9QQRtLvuL0gMKvR4lpvLLwP4nU/Ma
	r9ccGiG/C8mKJjTzFkM5Lmtm4DRTaxbabSDl4UWbijGskAAFH7+Swt1DFV2oTYmnvPYrqv/hYCv
	K6OX5afuQMeg==
X-Received: by 2002:a17:90b:4f8b:b0:3b3:bd07:665b with SMTP id 98e67ed59e1d1-3b5e06844c7mr11100358a91.40.1796666541397;
        Mon, 07 Dec 2026 10:02:21 -0800 (PST)
X-Received: by 2002:a17:90b:4f8b:b0:3b3:bd07:665b with SMTP id 98e67ed59e1d1-3b5e06844c7mr11100326a91.40.1796666540881;
        Mon, 07 Dec 2026 10:02:20 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd40701sm314690a91.11.2026.12.07.10.02.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:02:20 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 23:31:40 +0530
Subject: [PATCH v9 2/9] ASoC: qcom: lpass-macro-common: Add missing v2.9
 version string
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
Message-Id: <20261207-add_shikra_support-v9-2-0de030b0b6d0@oss.qualcomm.com>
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
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796666524; l=1281;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=f/nwwRyjnEUJbdgBBiY79dBsBgqzfV4KSRegkdQpAWw=;
 b=6m5fL7Zk1lS83rEy8QR8hGJ7zlt3wg85MJ6KFVZLxMM0LCvHteSwE1R8RiCnjtHCIgcQ8oFs9
 st2+tuXE9PND/OysE6plSRo1Okbr8gSj0OhOD5R+9OlKzilWI/MBYqT
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2MSBTYWx0ZWRfX3zgfnBJ7pZ0u
 en0OD3t6p2wZ6v8QALiTvN9+0yQPQ6Bx5vYXPrwyImyq1hmoNICovXk3SZVaRb9pu2vkASAihs2
 7VSdCbD3LycAK8PXVCMjGokdkf3ryzNr2xU3KdJQsi+z6GYgWeBKiplA0DoaNpdpx8MrvXfwhAi
 I1nwfOtbJ7xXsKLz2ogmeKEAuXN0ek/Ea6FhsiaftrwA59N/Sw0+8V+pAo3HZ45kz8FjrpTe0Sd
 DL3odVbwH1rLIFZuSVLMex9MdHEmtSA78d66Hu8r8wZAvY8emIBH9Oqy4AXlv1Q9RTAtVCPzLrN
 9qhs781kc4f5vbJMCPEHl9p4xBkBIeF+Ym1wILXEBCPTvKTJnWZ8Q9MFL6nthD+DhYmSWNJ9qQI
 QkgDSqLZ9KJjlqmShawc5DVIIVBMmFc4kJJhkktlrPidJgCeDrcj36XOPQ7ePlS7iescb1Mb8cO
 +Vozr6bx/Gye4alnxFw==
X-Proofpoint-ORIG-GUID: VWb2hUfISWXx3QDMeM0FdKJ75pPOp39Y
X-Proofpoint-GUID: VWb2hUfISWXx3QDMeM0FdKJ75pPOp39Y
X-Authority-Analysis: v=2.4 cv=SvIFe/O0 c=1 sm=1 tr=0 ts=6b16f4ae cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=nrwinYagBEXx2xsFsuYA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2MSBTYWx0ZWRfXz9DUPhzeHU+l
 WkVGu6NyaUxiC7Bk3nX332xbeNVb5yHpfhImVqP2CkuB6+mgkIVyJbgkmA8MIciKbEMMx7vyq8p
 t8jxpguhsVtskzhSagx/Cjgomiyaygc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 spamscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070061

LPASS_CODEC_VERSION_2_9 is detected by lpass-va-macro.c and consumed by
lpass-wsa-macro.c, but lpass_macro_get_codec_version_string() never
learned about it, so the probe log reports "LPASS Codec Version NA" on
those parts.

Add the missing case.

Reviewed-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reviewed-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Fixes: c73e2c5672da ("ASoC: codecs: lpass-macro: add Codec version 2.9")
Tested-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Reviewed-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Tested-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 sound/soc/codecs/lpass-macro-common.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/soc/codecs/lpass-macro-common.h b/sound/soc/codecs/lpass-macro-common.h
index 10ad682019fa..573b2145e1c4 100644
--- a/sound/soc/codecs/lpass-macro-common.h
+++ b/sound/soc/codecs/lpass-macro-common.h
@@ -68,6 +68,8 @@ static inline const char *lpass_macro_get_codec_version_string(int version)
 		return "v2.7";
 	case LPASS_CODEC_VERSION_2_8:
 		return "v2.8";
+	case LPASS_CODEC_VERSION_2_9:
+		return "v2.9";
 	default:
 		break;
 	}

-- 
2.34.1

