Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136190;
	b=d0FPtuFYU/PLt/wJH94LbIg6/RYMJilLKhpva4PjELTBkEIbg839QqRVu5vLtdUI8om7
	 IeqsuIxlIwf3Kfptcbbw+3cC5HCueg9+MYig5lvmjNkKhTWgQJFs/g7yp5R08/ZF22ISO
	 kYmqyN3JrVBSzpywkZqb3N8vUHMMJYlnh1Zhx/3EIs8qVdiLoV8RnnQG4n56bg1Y9sgkI
	 UKyWJiN8+B8PtsekEGW+bfMSVwXlV0oS198jYg6ePyfUrTZr7QtGD4Zm87XJzv/2+aNFc
	 TXVVHSq8+gpyPxxd9LFQw5nEFoGPlWwA3sIWVTX7FA3biWpOjXUoua/5Gabc1RB1EoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136190;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Qzu0Dh0IQthe84pbZEWZg+T7/jPiE+4acQdAVnnBBFg=;
	b=DWOa6wFxVAoYB/XYzunxvwvE+mHKKhWIwSS2VfjiL9dFrk6xgXbzl7M6YVMk6g3H/Hqu
	 G/ysKS8T3ML909fFOpfnKI9smMRPLAXpcf+JI4ICllQN4G+hZFtFTvfRt8cXmaP8PyYkW
	 D3eD8QLIaXQoUb5IBPXq+qDNKIhAjKDpFWSzXn/j62TI5fIhExYsTAphwmhOGchjey3h3
	 OIvxOfS916h6ilvQjNNo17ICTtbTEimbM8qrKu3u2wc0u27cXnw24tek3QnmNuZ6oZtYT
	 f7qdLm8UcB+Uts2syH+2l2UoY8ubQCVw++ZkGVBfZ4mjKYam760wJONDZai/0qOtn2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="gsJJrDT/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GT+LBFyc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D16FF606A329
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 14:43:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D16FF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gsJJrDT/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GT+LBFyc
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1i8C1722819
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 14:43:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Qzu0Dh0IQthe84pbZEWZg+T7/jPiE+4acQdAVnnBBFg=; b=gsJJrDT/B+FQh1Uv
	XkvYJdl90Ya2ZsIBZ5QFbgtU+OGOB/RicJk7aO8rN8ovoyhyt7outD6LaXvdQqqo
	lrV4gsGFzKYoZQfjFGk9SHXd3DdterLV92aArLKcj2km4BBzQ3r948NgrqhXIuKV
	8h12KVXAaXAhLIUZwyXUBT/dpmcKCbWbcxQ9mrdAlVSnFv2dG5LptdCu2+tEEvfU
	ZIyjUkPplFYOrIBwzP/ixvBQckZKI4Nn8xrRsP3YyicpSJjkKLAtwUuX9Lle7YXg
	zSMojXdFmf+mwtIze8fYWe3CN90g6tsaVXC/c1fNPQjYY4LDPvRK4wUgzcN2HKjt
	ZhE21Q==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbksfb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 14:43:07 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-920fc1d3ee1so27732736d6.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 06:43:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796136187; x=1796740987; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qzu0Dh0IQthe84pbZEWZg+T7/jPiE+4acQdAVnnBBFg=;
        b=GT+LBFycuQcWbIqJpHt8jTwVemkP9JCGCLDmTA7MmGVlINVq4eQPYS5mLzC/V2Iexl
         yHg2k9Xm8xNv82IEmXK/dABIsGVQ/s+b2jaupx5WsKweeEw03sUR7GajsgQ0xP9JNT1O
         0fSxZ+3KxnwlhuBgNQNG/R9srHZVWwmxbVVavDZz40xjMAJRuTFjKFboY1loaBF2UDrU
         IS3UXDD8AFeqSRZMcWU9T+7LBvZG++4bOzCdg171ud+Du6rmo3hN13nENltXhJyoHefK
         idE67ghfRGH73GV49YNTR0+elK9WT9eXkKWs+g52UGgAPP/qls/eSWXqP2lyFXwtk1TP
         xBKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136187; x=1796740987;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qzu0Dh0IQthe84pbZEWZg+T7/jPiE+4acQdAVnnBBFg=;
        b=v96CmyYZWO+s8rKl0SrL91dtofiJFZMREtARKNXZBiPUUXvhtUo+6pbjAZa+eEa4Iz
         h/kv0v9ARDkhj+aTvc0j3k52ceIrLe0MgADkXDtyjLuPmlIEmuacvtRB4XGsGh0xUQu0
         wThi0XU62111EHhfYCWo/uYmITxUaV3d7E2Os0td/GGTHhBc9QJEeyNKKqsHvlaMHW7+
         e3wi2Y1gxZJvHj7pp84qF6Z3DHWfU6XRmC33ZVmDSY9c4aC7XX0J6Rj3mW4PSRZeRYAa
         Hl+8fRjn/0tltS07aF72nVVskuLbsVjSDuZ6IhdkeJlJQ2D7/0A6C2OLEqIzz8fV4Zx1
         LB1w==
X-Forwarded-Encrypted: i=1; AL+hErFPMui2aVIoE5q0g0ycdXjZKDMqGLfpHhlw9A9pzlvnZkmJeDOghbQxO+66z4lBLsNflEuMG3LyMui6@vger.kernel.org
X-Gm-Message-State: APuU4Z8XKQaw80+z61CkShbFP8AoK/PzqOr6fSbLj1GGua+8snLe5Q+H
	4iI25wDkFlvtYInWwsdmUkOY2+Em0GrpxuvzVHyvxNi+i6fvAg2uD9WtXrwnarzQSXSuDBDB8Xd
	zzH+8BSvPpAInTzfM2nbKG5BsXopCU1iisDz00b0cwG1lu4pSSkwkCI1pCuHtxj18
X-Gm-Gg: AZFdTZfxW4/Mp8Z0rPmZye0L7PR91mm8PPiMX4X5IhlEqdCIF0Pr1liOW8HOQRI91YO
	0l+7wvHyNg+z/x/8elpfvP/eSb7iYsJ4OsJxG/xxJiJV5+wjV8Ty543Q9889CCQ/pdoi8xEEZFh
	mksgDVWah4iBgL4088apJZd1O56hLaqRFBdu7F5Z2d9X93iTwhdmiY7/rUQqpaPEnjDH9GU8eqm
	OcbeVbJ6/C3vujHTY5LsOh8OYmEBR6i9hNOIgpUd51K17MMu+ctQFM/DJAaIWyCaridPYqdQMvw
	WBRiHmk7XSN4EUC6ieZTHjetiNvKf31oXdmj8tgCHqWMdc5lhvklCH4pMgYyW+2GyL6yrbyJRcz
	fEpml1w6NQfNM9M1sixUiCJkOgsqQXLttFA2xTsNCPWhNwoZ6pxJksJTZneY/LwD2dbsYtQ==
X-Received: by 2002:a05:620a:a786:20b0:949:6e6a:e85c with SMTP id af79cd13be357-949ba997457mr6979843985a.4.1796136186983;
        Tue, 01 Dec 2026 06:43:06 -0800 (PST)
X-Received: by 2002:a05:620a:a786:20b0:949:6e6a:e85c with SMTP id af79cd13be357-949ba997457mr6979838585a.4.1796136186417;
        Tue, 01 Dec 2026 06:43:06 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae68a9asm1274291366b.30.2026.12.01.06.43.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 06:43:05 -0800 (PST)
Message-ID: <3b66cfdb-708d-454e-984a-e8d4b48edf83@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 15:43:03 +0100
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
Subject: Re: [PATCH 2/4] arm64: dts: qcom: x1-hp-omnibook-x14: Add the
 DisplayPort audio links
To: birk.skyum@pm.me, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261201-qcom-x1-laptop-audio-v1-0-d0b2b8b3a38d@pm.me>
 <20261201-qcom-x1-laptop-audio-v1-2-d0b2b8b3a38d@pm.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-qcom-x1-laptop-audio-v1-2-d0b2b8b3a38d@pm.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0edcfb cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=mghyjnV4glCbU3Pce7oA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1OCBTYWx0ZWRfX7RZpjc6EFHgK
 BOWGRAXI6HjaDdUJd+4C0eXteljMl784pfyDlog+mJVn6A7qNdZg/cWYYp74IM1pLjAWcE1iVhn
 fg48B01dGuCINQcNVvXP3CQUx+wgChI=
X-Proofpoint-GUID: QJMHUmbyHdm57aGT9pVkliaZgzxVB3L1
X-Proofpoint-ORIG-GUID: QJMHUmbyHdm57aGT9pVkliaZgzxVB3L1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1OCBTYWx0ZWRfX8lw7PytXIy7C
 5R3ucTp8z+IYRxMnIEsaMhimxSAgFa3naSzHgPMZGmzrGYIwp+4yr5NY2ZXHsPAKhC0KlJXBTk1
 jHpEyczeoq0R0oiWpDBeW7nt+nC4upQVwa2H/h1mBxAqef1/6iF91exFezAL5HPgptay8oXuYWZ
 maAGzNLTJ7Tee9MAeT2Q4Bt/LpWhteZoKbNuRqpvs6/HEbiGB/Mhe6FO/ZLRzgb+XDjK5chNLgE
 gdARUej25ti6Gi3Aa2WaAYjN9oPNMYR3yQZ4NrWeUdOeVa7+2jRfkxrZXcks7WW2ZTbo+8TEP1N
 +5qhcJeteGEQ2TW+V2ClHKCrGJz5cgtjLb/G7kKB5Dkh7J1AzO8aadtbMcdZfsr9eSb10Xs4KkA
 LqhA9qX0/m63Uo6Ar5JP9bP8bkfT2TN5kf0FeB0NZgwmIf7cquL0bshFEG+DMEhGfr49OYwGdV/
 wRA9kXZstlhl3DlLjRA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010058

On 12/1/26 12:36 PM, Birk Skyum via B4 Relay wrote:
> From: Birk Skyum <birk.skyum@pm.me>
> 
> The OmniBook X 14 enables the DisplayPort controllers behind its two
> USB-C ports, but its sound card has no link to them, so a monitor gets
> no sound. Add a playback link from each controller to the audio DSP,
> as the ThinkPad T14s's tree does. The laptop's topology in
> linux-firmware, X1E80100-HP-OMNIBOOK-X14-tplg.bin, is built from the
> T14s's and has the DisplayPort graphs.
> 
> Signed-off-by: Birk Skyum <birk.skyum@pm.me>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
