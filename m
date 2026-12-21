Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845315;
	b=FJm2uyUZJx/tVaEToL6yOA1cbd4NZmjJ3cZztzF+JLvgVJ8IyoW28/TcIE0dHAPpD0r+
	 kfCO0/Cx5uQsAn/y2IVJgRJufrEdWynqLn0umE++MJ5M1KIGM5z5kiHMLGtbBaNmObt0T
	 m7uktk+mITktHVuBLQWvVENHjVv60TGyfkNPYDakjSb3UMhaE9lCORjWQVlKjw90tv9X4
	 iq5CbuvmzReDwPPMK57+9V+qzCPlJ7r9v5BUUtrFnEajAu51jhGQUcVpr9uGky/CFUUVW
	 Wr3x+98f7CeXVWhOVMFzwvuBmZ+GfzGpCfF7W2ZUSdTVq8OLpKe3X+52/xjUMTX9mfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845315;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2hG/0pvEg5TXzAZ0ilOlLRh/muHL2XwD4uWLE/5ZGcc=;
	b=eT3LFA6Er34fCRS3Nt2e8ff7A9Fsj2TgFvF0PVOG5g9AMIawBftRbW/UYxvRtynl6Sef
	 Zq8/mqTiX6xszU8W6+Mh1X4OtJX8W0DAP2toG16XaJ+oiTBECRN1cu1/hUPXzkG9TpHGp
	 tJzFWoozeL+/cnhhL6FJ6F541Yda/7tnfHl7itPxFUlPfJ0Qfl4BNr546O6WMjugKA0yQ
	 5rGSL9j2GWRbuTvHLnVynXBtn5ewIVmnr882U0TgIbFXW2PaEIHE9ja+AO/3wGPThpRGx
	 kPBmTySoP5dsAP3qVuao7MuY4yeNB2WP5pKD55tPFPh73TNuJeZE3KM/kQZz9gxQiAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iUswJrY8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P9ep7vqD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF75C606A33C
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 09:28:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF75C606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iUswJrY8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P9ep7vqD
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL97Eje1559422
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 09:28:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=2hG/0pvEg5TXzAZ0ilOlLRh/
	muHL2XwD4uWLE/5ZGcc=; b=iUswJrY8xhGLSlHDgTTWGXExd1p7i3NSNUC7an6n
	/YNr+y9D7rVBwgICX4UUi8joPa7OoGBa0X6k8aUBWeHzMnP36qvY+NOWDQTJHsLM
	qU7/2Km8t8/xceSvOr50e7dN67Mz+qwqNHOUK1hf5auUWrb+IVE3keWQ+7PlK/lN
	mgjgGY8TZ48wBmIgDRXgFIDmdU5lRfhY0q8Df7Vde4J7+zuHpnd5bQZIJ63RXSfc
	TFNG1H5Bl18VLvtaIDMn8xClQjrpVW83NbqBvQKQcPRfW63aPvyMJUAufsakl26l
	VSzUELS9gD2j1ZERdqoUz0gjuqTLEKjvSrTgbJScFRUXzg==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq16xg2fu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 09:28:33 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1383723dfddso5481650c88.0
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 01:28:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797845313; x=1798450113; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2hG/0pvEg5TXzAZ0ilOlLRh/muHL2XwD4uWLE/5ZGcc=;
        b=P9ep7vqDdG06ucO3TKbf9ISNHew8gYJf+o+iudZIWgQMWn2RLNsdXNoKrVbO4uWh+U
         UXBpW/7uK+I+6Qgw6wqSQeMjNVrmB0TmjayR45i6H8Q1iEPXyOwZ2d/4aTHc7s7dfDeB
         9J9rzakHlPzkeXx8P06mcqr/CZNs+PdDOe7hwHFnipsZBRxbxL5/jI6hCLcSWa8DwPaU
         YvGLTJWzJvMmJ0SZ1YGvszGkFKRg1egiE6fjhDTI+WHWLrqJWRMi1LsOBCneR+LRgSSP
         UP5IpJDJmclQvXQHQ00u2cp+keCY83zCuMwAib03WgFsduG81S99LwWhoFvlhgZx9Qcx
         xn7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845313; x=1798450113;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2hG/0pvEg5TXzAZ0ilOlLRh/muHL2XwD4uWLE/5ZGcc=;
        b=rMzQcRprfR5tgRHH8pH0kmewqJy9Oh1DcYwMPJfa308MDQV2WumFHkKRH4R7iC6ZTA
         ZQaBIjx53FQTR1OZlZF2U5V5bAbJY2styTPhZjfKp2PvG0TJ9/68u/q2cSKWyr/DxrI1
         RIaO/ok6Adt3doxbziSQ1yNriXQkl8N0UlOmqfvtfiMIYk4U0+wRztrsFuqflM0ptqak
         Ql8LUG9Jy/+up+X7n1FUa5VucAwi/EEBTiCgwGO0NrlY6IJLDuI4ZJnP1T2VRGMut5gS
         wZqQIVDygBMbU9kdcAAdeks+0cvxM/TFmmzphWYMWvUFeX/JGFYTCQRBKixhMuWlz6aA
         Z0aw==
X-Forwarded-Encrypted: i=1; AL+hErHIEhFYxQzFp28uWe7gFesJ2/bFOXmoYUDMLYMKJG9Bx/cclHMAYFqLBJRMPSK6H+d0PMJfaUxw4nYB@vger.kernel.org
X-Gm-Message-State: AB4q+uHSHo2nM3aIaM8vt0KtSl3h8MoXRlkZ38Hmn1aluiNEd8WJKj+a
	rTE33NH/MGO5DEWAsnYdMsviN2R0zJVlJHxUEuQQ+fSLoKYdDBZTwJcf65W7Q+JsBdt3kF9qPla
	AMJW8p4GRkQm9W7B7kcOfmwBW5qBCcfiX3D79XtJ3hCYd+C9vciyN9pPyn1jv5NS2
X-Gm-Gg: AZFdTZfpwZzf5RTODQaSaxwtWJTYOHVgrUxLfMF2cE+MtRX2gh9JQZsQY7rfWINObIU
	TSIjKiuHnH5y23YVLnMgW7aSTPzyQeF26Oj2qmkaTFI4GalF5SvL7fnreoaZ7qbNC8wYiBECjvi
	AJZ339TXBjxfsn35bOZK7xRtf8LoQi9Zr/9T3O78QMrzFvG4tDHR2p/8cb3caizgCotUgViR5qm
	kFh18fNdK2WoWRlp5uT40GvdUAyZYBWTpfZF+AUxKClaZZkfqvaTjVCW3sTnC7+1oXqSI1O+WIt
	5Wb/PNJa6wMce9vlizKlgQxDSGLAdYkgZjmFpr5yR75X8ku0K2dxH/K0C5kf0pesqYxR5N17WRl
	/HNi3YPvO/chXoxXquBYNid+U1BMaYOd9hrpUhjhE4MipowgOt2CuQ/VM9Vo7LuclT9ZVFgxEd0
	V4Le5OPD55gD6H2oIskzaSmy1hCQ==
X-Received: by 2002:a05:7022:41:b0:1b2:366a:e7d1 with SMTP id a92af1059eb24-1c15152aa5emr9427755c88.32.1797845312581;
        Mon, 21 Dec 2026 01:28:32 -0800 (PST)
X-Received: by 2002:a05:7022:41:b0:1b2:366a:e7d1 with SMTP id a92af1059eb24-1c15152aa5emr9427729c88.32.1797845311937;
        Mon, 21 Dec 2026 01:28:31 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm22081517c88.12.2026.12.21.01.28.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:28:31 -0800 (PST)
Date: Mon, 21 Dec 2026 17:28:25 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC v2 0/3] arm64: dts: qcom: nord: Add ADSP1/2 remoteproc
Message-ID: <ayjxOVxyeoL_RlCB@QCOM-aGQu4IUr3Y>
References: <20261221042122.589741-1-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261221042122.589741-1-shengchao.guo@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=NZ5zRGD4 c=1 sm=1 tr=0 ts=6b28f141 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=h0-5A9aEHOBIcx5HuEAA:9 a=CjuIK1q_8ugA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-ORIG-GUID: 7bCskxEOlBXLoG-3NYVf_d00B77hKOVp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX3GsO1nxbOzgB
 boEfe60qZHR3aV5RkMQWPLIGkcS+rsmUs39O779XtplEydeNIheTbBfk9ESDXrqFCCc+6YQzuLg
 0ZX8Ui+mtQ2p/+aJ8ksUrSb50+tXczxkaNSLFTBYddWRJXhpw7uNW0BImGuMV3Z7f58HKLr3UpI
 //Ev0fdkX9urc1rx7psEht1Hz2QTfbXWSFEkDORBCEstBj6pBhDMBhIPctofd4JPTkdxiVA/eao
 vTYfvk02jRTk3t0+/CmN2H0NIYenRU72ZiscHj9HnLdS9BxLY6NpO/5/drWuBKst2TdTvT1nOFg
 f1PWx+ZnNSrVYCAKcpB7psipailEwE3GSBYrT+5YeSabYSRUTATOciYEJjPOMxB3irKMA9yhvD8
 JXLGCyLqzoANyAVwtoQN2oKnPtbjZGJZsvlHuc074Zp9y0PeBNFu69F+/jvfzFnhd+M46wPrGl7
 rnDDPLp5oP1/jZKUkJg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX4OJ2F2T8yRqy
 gaYNXkWoSnGuxBWK29f49oDqTCm2xJkMTLycq5m+JhXb2/24PQ/Ov27WcNXh3/umzBXaD0w0bK1
 n7xQC3RZxu22LzL4k/qaj3GosBUvl5A=
X-Proofpoint-GUID: 7bCskxEOlBXLoG-3NYVf_d00B77hKOVp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0 spamscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210026

On Mon, Dec 21, 2026 at 12:21:19PM +0800, Shawn Guo wrote:
> Add the remoteproc and fastrpc nodes for the Nord HPASS ADSP1/2, and
> enable them on the RRD and Ride Embedded boards. ADSP1/2 depend on
> resources owned by ADSP0, which the remoteproc driver handles from the
> per-instance compatibles, so no extra DT property is needed.
> 
> Dependencies:
> - [PATCH v2 0/8] remoteproc: qcom: Support the Nord HPASS ADSP cluster
>   https://lore.kernel.org/all/20261201070137.360878-1-shengchao.guo@oss.qualcomm.com/
> - [PATCH] dt-bindings: misc: qcom,fastrpc: Add adsp1 and adsp2 labels
>   https://lore.kernel.org/all/20261201090219.414376-1-shengchao.guo@oss.qualcomm.com/
> - [PATCH RFC v2] arm64: dts: qcom: nord: Add DTs for "AD" SKUs
>   https://lore.kernel.org/all/20261221025509.555162-1-shengchao.guo@oss.qualcomm.com/
> 
> Changes in v2:
> - Use hex unit addresses and reg values for ADSP1 compute-cb nodes (Ekansh)
> - Disable ADSP2 remoteproc and its SMP2P node in nord-sku-ad.dtsi, as
>   ADSP2 is not available on "AD" SKUs
> - Link to v1: https://lore.kernel.org/all/20261201091727.415871-1-shengchao.guo@oss.qualcomm.com/

Disregard it. Sorry for the noise!

Shawn
