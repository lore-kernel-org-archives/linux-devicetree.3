Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680942;
	b=LbqsarOunKN36j/Bqqttj3fNZlOSN2sEKVPfh04epBsEotxwbPNhrnTnX0PmIE5xg/dv
	 7bO3i/RFYXI/NMVFygPLZc2k3ouQn9H5oQvdt+WBOlREiwkfdlE9izQhWS/uSEpFSAUA/
	 CFRmt21SPije1AXWf4r80jYltOKc290aJoZZmSKxyVHLYpImCgc4EzhaI4Ypesey/I478
	 mJRwjyQrRbmEUpdLQiZqY4FhFyu3opkp7ZECo9OH1dbPZuWiInpjeTpnIo9gvTgc1oaW2
	 6pcRy3O2qJF+S8KUUXe2ejfGiG+EsGxSvcW29KnN3z+35EITxHu+LuZspBMExAtMJhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680942;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3OGKRQlRozpmqjvYAGqhSCu1cFCLI/iMlevzoD7xxG4=;
	b=zQGN/SfQYLNqXkI7BQjeX+2PBs0OcYWJFtHno9dhckfmRO4BU7q77G227CBrcfW88JPk
	 7ahz0rXih7FuiJXj6MxrkbNRMKvAONUxZMftSoDX/wSkTZoA5zZ/MENilU26DAXWPJIfk
	 Djb9sW/rAoxCu2UXShXz4yb53YE0eqyvEjEwzjNeGcw2zDvKs0ZUi+fPiE3qiRZBqr98b
	 O0cu8GvBJ0m9B4o75j3qK7BFHcDuEfkkMRXP9sdEgsd6Yfuyn/FeXBjcywMYuXFaVYD6T
	 MOnwqOB9oGV6KaamTAUIDFYIoUsFBcGiv+Vcwe3zSHpR9PlXUxP5QrdQbnfR4QYmChg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QvY6194z;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M6+ujlA4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6B90606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 22:02:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6B90606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QvY6194z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M6+ujlA4
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7L3V2o280695
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 22:02:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3OGKRQlRozpmqjvYAGqhSCu1cFCLI/iMlevzoD7xxG4=; b=QvY6194zDOAG6vWC
	fWe4syZHrfVPKR0xQsV5COS2iH31gmMDIxkrbMparH2XjDxr/BkETRUZxpuO7+P/
	WnQuOHE+bRnzaVlOAsLJor9tg33cGu6wghMFmbcz3a3JQ/pveV3SLFhOVtSL25zs
	disfMuTjkMJhag6E7Ds/707fYLfYvnAJTM1U0edOZRb8nEudWOTCz8rbxWu4Nc6u
	rvpwomgfJul3s7wkINNx1onJ+N4zoDkF6UczUbB9C83p1AFCI6kGcgGwg9GHs9qs
	lUJZsj/UI+j2Q06Y9nXy00m+rG1e9mYOKnpFtJpKqu1eLBMQmEd8WK46iWdki29o
	qFoGlA==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduayjuqf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 22:02:20 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99b8fbf29a9so607173241.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 14:02:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796680940; x=1797285740; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3OGKRQlRozpmqjvYAGqhSCu1cFCLI/iMlevzoD7xxG4=;
        b=M6+ujlA4TDKpmH+mfx3PGiUhVUaRrzHcdbsVdv4wnl2aMGZJzuiSr6YFWd7xoEdzyf
         KS1wfCLn+ojesA2VrEEW0fcuxrsUMSz8s87ygjhwXa4t/BvdZxL01TSL4exzybgBGJEB
         6ZVRxQxHsy9D7LXnQuzzmb/SwEBcnaBCkjOMDWAtkYbtWLYmuqB7EM2iEPGSbtzzaR9D
         J0xkawKkVr2SA4yaekaQwyo3eh9eUX8KRCNO0N4LqI1Yxd67thS8V9YBtQ+Tix8mqLZk
         iSDBm1veZa1btmvAaJn2cxPFphwP0tEykDC9xbiM4eSOKTV+RETaIb9yxQ/lqdXXux4N
         zKmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796680940; x=1797285740;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3OGKRQlRozpmqjvYAGqhSCu1cFCLI/iMlevzoD7xxG4=;
        b=dPj/r42KThJBcONBXrnzR/ubssTpOCiq/pudIYFM2WgfpbE1J9FbTyoHnLddNBHPpb
         u6zgVqgyiDRNJe68bxWb5TWoYD1t6hsEbGEFPMGo2fH2YcsR/3XrZkckdfLZ41Q8X+h9
         YdtuK1yTk33LdjUeRzzKBmW5qTb+9CCvFfa4RhydllJOVBm9HIe6VJA2CTC0fcwpwLkK
         gSj1s4MjU8RNMW0D1rBY6wuJhff+CIOHCKzfXX14eBFGWA2qFbT38oHCmsgv73Awg+uh
         YR4fPWWSvw5QYzs2avPZrJwrfPhAKzgH4vhnbni/bNIhAoxG5AdPNccE4Mi3BH9baEdZ
         g0dw==
X-Forwarded-Encrypted: i=1; AL+hErESMUvid2fGjS3L7semmU+vPfa7tZMUVDTHHg08buER5xDKOefYoXiXXOuFn2CPn506E0AQje3ySYOS@vger.kernel.org
X-Gm-Message-State: AB4q+uEbtb4JPmV9+DbkEFjf+4jJl1rJ3AGhWcUL53SljWQ3BgJjryCJ
	JUo7J+xH7ORHb6z8eZV5RvDgkvZum9ToSva8q9CV0BWHbYXaVDn5h6S5MYtEpYOoUuav+qNuhH7
	xHN3gJZTLwRKcuL5i0h+ExQ6sahadmVqtWDp8zjGJKcixA7Kwgqt4jX3glgAa6yHG
X-Gm-Gg: AZFdTZcMtyJ5lGs9Num0urCyQgwIabSBE0fKxOohTKnBWhbThq9grW7KHHbpvsVjQVP
	FX0RewNFzsjLq6EZ/51EyiTijYReks+2Hs2ieJJePanAXNeb60L/is/iIooT0Er3w0i4kw7Zf8U
	t4kzcVXnF23KXhhOK1BKadUfCkFrFapos9sIadFdUReVNpg4fknWBi9uaXMfzACu62oo8TDlgn5
	6IpwnXGo5Cd4l6PspOfjA7AfHuqcP9cuvYNN6CF6wJk1/TJosXUuZktMxc732BO2R416jShI65m
	Z0dyUQuAqWSzS3j2isR0R/kd0XA5871fJhWyqQdqSmyAXJE0FhhNba8gGMa1ez1QXDCJUtVJ6U3
	exlLx0Im60hHnZG3Hg1BBfbjq70UExhe12N05yKFvs8ecwrv5t3SzyC8NQX99UmSnNJBN/12h+S
	R3wJCqekFkaDsZSrUxLC9Xk+ZgLHtD/2ueKw==
X-Received: by 2002:a05:6102:4194:b0:7db:2009:e9c7 with SMTP id ada2fe7eead31-7db2009ef9emr3364433137.9.1796680939626;
        Mon, 07 Dec 2026 14:02:19 -0800 (PST)
X-Received: by 2002:a05:6102:4194:b0:7db:2009:e9c7 with SMTP id ada2fe7eead31-7db2009ef9emr3364414137.9.1796680939206;
        Mon, 07 Dec 2026 14:02:19 -0800 (PST)
Received: from ?IPV6:2a05:6e02:1041:c10:959e:9be1:6523:696a? ([2a05:6e02:1041:c10:959e:9be1:6523:696a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e0b0c9bsm27478600f8f.3.2026.12.07.14.02.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 14:02:18 -0800 (PST)
Message-ID: <bbd46f5a-35f6-4d53-8e62-7352639f68ad@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 23:02:17 +0100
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
Subject: Re: [PATCH v2 0/2] thermal: rockchip: Add RK3572 support
To: 1579567540@qq.com, "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org
References: <20261203-add-board-ok3572-c-thermal-v2-0-2f1032e09890@qq.com>
Content-Language: en-US
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
In-Reply-To: <20261203-add-board-ok3572-c-thermal-v2-0-2f1032e09890@qq.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3NyBTYWx0ZWRfXxBAP5T9LEjAP
 rnKawAdaCisE40bngwUfdAUJ459si12QLFPX9qig7AZk/NmQ6A3U/yPxaij9dB2iC3hM33uL+wP
 Tia4U9bPAmqS1oeXIs7+Wt6JWe8rzTooY8waqpS2N7E7YFziN2KCpD+l8ihWFKeAgCUvbFKRxo7
 +iKLsdUZbs+DgvXTyS9UwdceV4nDJbJtbe6tGOvM1lD9E3SOqGtRgyR0zdxQyqPEj9cRhnnef+c
 aTAU6/UKM32xA3wWHKwlmUH3EgDNjypMu7dw231i45VbLS8t5r2QW7mkpfepOdwCpRPo3GMYBLR
 IX9+dfTRCoY8M03gcNqmHd6ZvEoU3A+JBDZaWEJ9BtZNBSR0prnUxUPdFfjFJdXFoEoyPeQih2p
 S/J/982C/ppPI1NwF0iXDR7+EXk/d37/k3D9iPZ8YbH4jtzdBFrST6hZeajoPh63x2YvCBbv9UK
 5MaPG8hFz3Y3cUPhIZA==
X-Proofpoint-GUID: ouJ6TtOxs7UDSLmff-8A3BTqFI5p0sP2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3NyBTYWx0ZWRfXyRmaisaIhFxH
 VGntm8pPe6D3YWSK9ahHa0jgxErAgkMJQN9dhFlHkGMrvJdegukdkOberiURy47kXByKmZGDF8P
 6JmkHp06/p/haduqieA6UmWycMtNcRU=
X-Proofpoint-ORIG-GUID: ouJ6TtOxs7UDSLmff-8A3BTqFI5p0sP2
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b172cec cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=QyXUC8HyAAAA:8 a=7CQSdrXTAAAA:8 a=JfrnYn6hAAAA:8 a=dZbOZ2KzAAAA:8
 a=yN63g6Q-IRW1ODs2ZiMA:9 a=QEXdDO2ut3YA:10 a=TD8TdBvy0hsOASGTdmB-:22
 a=a-qgeE7W1pNrGK8U0ZQC:22 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 phishscore=0 malwarescore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070077

On 12/3/26 08:10, Cunhao Lu via B4 Relay wrote:
> This is one of the subsystem submissions for RK3572 support.
> 
> This series documents the RK3572 TSADC compatible and enables temperature
> monitoring for its five sensor channels.
> 
> The RK3572 SoC has eight CPU cores: two Cortex-A73 cores and six
> Cortex-A53 cores. It also integrates an Arm Mali-G310V2 MC1 GPU.
> The OK3572-C board provides two Gigabit Ethernet ports, three USB3 Type-A
> ports, a Type-C dual-role port, eMMC, microSD, and UART.
> 
> Testing was performed with Debian 13 minimal and Linux 7.3 on the
> OK3572-C with the FET3572-C module.
> 
> Some files in this series are derived from the Forlinx OK3572-C BSP
> Alpha1. Thanks to Forlinx for their support.
> Thanks also to Rockchip's David Wu, Elaine Zhang, Finley Xiao, Frank
> Wang, William Wu, and Ye Zhang for providing the driver source files.
> 
> Raw dmesg: see the v1 cover letter.
> 
> To: "Rafael J. Wysocki" <rafael@kernel.org>
> To: Daniel Lezcano <daniel.lezcano@kernel.org>
> To: Zhang Rui <rui.zhang@intel.com>
> To: Lukasz Luba <lukasz.luba@arm.com>
> To: Rob Herring <robh@kernel.org>
> To: Krzysztof Kozlowski <krzk+dt@kernel.org>
> To: Conor Dooley <conor+dt@kernel.org>
> To: Heiko Stuebner <heiko@sntech.de>
> Cc: linux-pm@vger.kernel.org
> Cc: devicetree@vger.kernel.org
> Cc: linux-arm-kernel@lists.infradead.org
> Cc: linux-rockchip@lists.infradead.org
> 
> Signed-off-by: Cunhao Lu <1579567540@qq.com>
> ---
Applied, thanks !
