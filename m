Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728219;
	b=oPkZN3gG5SG9ODDc4Azz/bGJZhzl9nP10L040AXEcsV5mmJ/3K7AVvSDnpsj//Nwk10X
	 2hPF0D7HHX+4D9EKDDRDQYIr87sr66mDTa1w3rW39mRHx63TC1HGRefg9BY2LBLtIW9Qe
	 eMAa4G0bml/7Py1RmsM8dWm4lPJWy0+L3xnZJyE+PQHXmrKV+F2G2cXMOwfMNOYX5aDQR
	 +XaoAm15WJwiKqus7bIYgqdoJ1DEXKsh7034WlBgFTUIysoArkA6JAoTouS82OgSTm1sx
	 +Uts5vXqKqMyqY1zEenCZFkclYcw3BhjZJGp8XwyYt9cm0+PmEDvm10K8ltTviQGDhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728219;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kE0L/v9ZxNg/KZf5vhbfrlqOJO7Ct8AzQDuII7CZx7s=;
	b=bpB3wTG4kTFYFSEu1DkLVAIqVGieU4JauqPvGdGyUaUobmWMqlq9TSLfaTeszv8s7gdT
	 KKpF8SeFFxhKHGQuqQvufBURYuPAH/KLzfQI8IXkrjGhBfr1QTMWrjXk+//xydF2/73R7
	 45H/T6r2zHOjYYu9Dv5pOHlrxCnCnFudUC5EcqaiVUp04VUqtHULLU352Kp4LqgWocNss
	 V7cQdA0AqphFYJM+x0uYpSg7tlQoI9f0i4iuY4KgnBMT6kQuoTkVWnqH2Lv3funFrnlnA
	 1p6dIesG3DayKMoMaQjkxDuyQD/RgkzwFVHsBeV9X5JLP3Ftm18l+xZRLXuHxPGEZGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HeQSC+nv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PDIca6Tq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B6A7606A32F
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 11:10:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B6A7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HeQSC+nv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PDIca6Tq
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8B4M5l956263
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 11:10:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=kE0L/v9ZxNg/KZf5vhbfrlqO
	JO7Ct8AzQDuII7CZx7s=; b=HeQSC+nvgiBbJnvUJpy1gHrbSWFc1AZVUu3tQcSo
	oWlr6zC6BCo+7i9L07tptxz2kKKi7QFrGo+nk6Ju1CEX4bL+1vPSnLVf9djFNSI7
	cNFVLLn6AB4t3oCAR+H7bP2QJ5oXNKJ/kXlc6hbgXKSrf46xIz7s5eBYUAiGrBgC
	R4fbRfxmMNXj7HSbiqVH3TRTcIn2bpPYcbtApcLXQ7Boy4fiIrC+6txFwPWWwrwW
	0XZoC+Tn2U4V6orgZY3JrYtPpMBUW8wFtgtLSUz7R14NCqtNt6DyJshNuFmTH2qC
	2DpH2uApfOkdEuvkDjx24/FAHr2g06dnHlzbJXiV8t/6Qw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hcttb6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 11:10:18 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9496ff065bcso536391685a.3
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 03:10:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728218; x=1797333018; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kE0L/v9ZxNg/KZf5vhbfrlqOJO7Ct8AzQDuII7CZx7s=;
        b=PDIca6Tqsg4u7QbJIu51Fsvc5okkaFPuNbj49fDRzrRefJTvZ5r98iwf58Qpg+ax5y
         UrwCc8NS0YaLAOtQE/UiEgltHS3/W5io3+vpT4QScTC3V7322DCYzRd9TGiqBKvrsUIX
         C3XbnN83oFDZngOys9lZ5XGIzQgc4NBNliTBCEwjxI0Y5RSthV6dZ80h1rE9WsDfiV4P
         6TEhnyyTYCVcM9GTehd6Sb3KBvHhpmq9kUPjuhEY7kUkojpvhRGhAkpGcE+2WlZu7Y51
         fQCv0R2F5HLR2uDVoMBWW40AcdVacN01hTu/cxSoFYqYAG7WZvsuCqiQIiDV5WzS5Q2i
         3g+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728218; x=1797333018;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kE0L/v9ZxNg/KZf5vhbfrlqOJO7Ct8AzQDuII7CZx7s=;
        b=KDr78b7tV0127F6TpVZIiYlpAh9rQQlmi8QEVLb9CaGjq1dTtZvlIucvG+QaHD8DFg
         AKTzIMS9MfLGtMxP2vyjXD4g+WE/h+myQ/vmOc3aL5wd3OzS4OuGLTQ1wUQ+AdiHcsux
         JmSOblkR2KDJdZL6124YI+KkpSHNrkknEfMyilsLBgr8GK9dB82+CnfD333sHatPJlNz
         pZoOr0TP3rQcuUbRRRnbVgcjBwk1Ka1ee5LuJ0O4W69oFROsh0FS8icN//bRsnseS0Tf
         Dvd3CXfeenal1rdAbcMnYrvT+vM2fj84+BXNp7JDYo9/AsYzfad+zTrvxzXBG+yBfuz9
         IkLA==
X-Forwarded-Encrypted: i=1; AL+hErHvAr4Ubtvh69kiC/aZ3BR8iQmYQXGFyqlYF63oVzuCfQGRQmY8NgLeWVa9ZBZr4FlpR8B7uTzCHl3l@vger.kernel.org
X-Gm-Message-State: APuU4Z8fJ7yNdITf4bP112w7kSh7rtqFN82ryXQ9sr77LgR7joXBMwBI
	ZEDjmDI1L8aBgWpJ9Q/L/+STgRiLncsYe+xRX4WotwGI7yin2nufXadD2AzSwTpkCQcEQ0QIx0w
	WvFOv8QSl/S25kbivfS+G2LwMF04jTgQA0fgC+zxAQzvWWIdsUj4NU7D5F/eqlBi+
X-Gm-Gg: AZFdTZcrl4uxNCNkZkH1FdjzYxnZG5Wxt1S9UXiawvzQ0hZ0WtkILlpweoIgUryBt3+
	qOxB5drOGXGcKhVHKZF1GFvWMGIv2VDhbkPeFxOI+RI4ctK3oPqcjY4VkpXDv9aAsHREC09VVF9
	5lb5wpwVvYF+TcMAP/2dVsN1zYZfYPhnw5thWnfw7XPH0t1aJk5+GJK9BPV6v96eszYSEWMMqA6
	txu1hTKutytMPbL+aY/y/SHFAYwOqEoT2BbfOZflSCzEn1p9pD8M4qp8Rf7e67Lb5574CKSb5UK
	VYbHLXdTJzgRDWtHkuyYBZ8KhVJ6UrDV8qPj76EAQOIjV3L6i1nP72N9hXL/IpTIV0eAYTJ2k+n
	wx9oPYETRdIoAJsfqbG7Su50bPRLLIbC3gj6/WTVncEPtdr/OPJPG+LW+MaSQ
X-Received: by 2002:a05:620a:8002:b0:94a:7b5d:a285 with SMTP id af79cd13be357-94a82f2a518mr1866760785a.75.1796728217470;
        Tue, 08 Dec 2026 03:10:17 -0800 (PST)
X-Received: by 2002:a05:620a:8002:b0:94a:7b5d:a285 with SMTP id af79cd13be357-94a82f2a518mr1866755485a.75.1796728216838;
        Tue, 08 Dec 2026 03:10:16 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07bf39a0sm76976625e9.1.2026.12.08.03.10.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:10:16 -0800 (PST)
Date: Tue, 8 Dec 2026 13:10:14 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Jie Gan <jie.gan@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 2/4] arm64: dts: qcom: sm8750: Add CoreSight nodes for
 APSS debug block
Message-ID: <fpbsc5bunureqrmaf7ykovokvmtkdfliuaeru5mxoycqzjub4p@fyimjiswdnxp>
References: <20261208-add-etm-devices-for-multiple-qcom-platforms-v4-0-4e3f42b072e4@oss.qualcomm.com>
 <20261208-add-etm-devices-for-multiple-qcom-platforms-v4-2-4e3f42b072e4@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-add-etm-devices-for-multiple-qcom-platforms-v4-2-4e3f42b072e4@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=VeFir1p9 c=1 sm=1 tr=0 ts=6b17e59a cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=Y4ElfvY1W1FPfAZC0MEA:9 a=CjuIK1q_8ugA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: 2cg0pUEE3ATvTmii5mQn2qOggxTat0Yy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX/DU+S62ReCLZ
 D5TgxUo4njklQ9YBe1WIJyyzSg8IuLbVT93mkd6XNgXA2wkXNrcWrJ4LHqCF6rRH4Noo+EW2wFc
 3hvGm/gbHZE2IpNwScjUx4MK5huBTRrLxKLEMuC/WmmB3NMiqHs37QATUzYaMv6iYjjaogIFxyf
 GJd8VWB4nD+wd9XCGYSUnkhlz/MYCfkJFlHffec9Ui7he/ZWTc0UNm3Dht33+smu9UMsauhDqLg
 /H1GyiXkW5fuBFkYBdzM4/XSPw1b2vsU9pTYUmV3dw0PSnbxNeAs+gX6+B80+mAXkt+zh7rFIud
 lHiBbUDGtebEAVfkfoqR3eUl3VsTBoLPJIFwIG1tE8nLLYUrRmaaq+OcAaVQEqHsh2TKzKEOT/t
 y8MmaGDnTWtMoiuAHGdgaL0qntG4yhIz5DNnC2Wr1CGDYNzMSXZ+D+Kt9tKK2xnc+FZCmu1k0DL
 /Dhu5LR3qUjmZJ/fTzA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX05Ero94yIfBI
 PA193+nfQ/130zq59GDINWelmpSwmi/0ecVaLcpCpJeLo2sLnmBdtT/F+Z5eCS3OZcJ9x97oBAl
 P2F1Vsn2yUCAbT1idMkEOurc9w7ohHU=
X-Proofpoint-GUID: 2cg0pUEE3ATvTmii5mQn2qOggxTat0Yy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0 malwarescore=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

On 26-12-08 17:57:04, Jie Gan wrote:
> The APSS debug block is built with CoreSight devices like ETM,
> replicator, funnel and TMC ETF. Add dt nodes for these devices to enable
> ETM trace.
> 
> The replicator, funnel and TMC ETF nodes in this block are physically
> powered by the CPU cluster power rail rather than by a dedicated always-on
> rail. Add a power-domains property referencing the corresponding
> cluster0_pd/cluster1_pd domain to each of these nodes, so their power
> state is tied to the CPU cluster domain and the runtime PM core can
> power the domain on before the devices are accessed and let it be
> powered off otherwise.
> 
> Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>

Since you sent this new version while I was reviewing v3, I'll replicate
here my R-b tags.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
