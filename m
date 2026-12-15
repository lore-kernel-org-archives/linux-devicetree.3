Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332260;
	b=mq6Mr80YPu9KX39164eEdY5iyUpNGD5IYR3FHEjeH7PT55J9Bj8EbucAc6K1TSgu2W9x
	 mpFLHpDbkgRGRfVpo20ozuYlIu4izlotzufVETV1VWvMk7CkQMbhzOJLdib/vzoGpPNl3
	 LVopcZyIqyur+soZCdIr4x3zkvvs6y7Cr88BLR/sSd2Umujft5Wf9gYznsZ0U12N9dy0Q
	 lxzc9O2y4yd+gpEdNehqolpvYUGjA4O6uBOymNFypPtNkABzHygrkz/+d4MwPM91HrujV
	 ES2wAs6Hf8eWFhKDhpE3VLIEY1U7S+E1kZdwpjdk0Qg2ylNGlH0Wu68eHiQteug1Uxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332260;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=nfkpJEr/mvx4x9cyTgveZK4WFxde2Xt+WmyNbuM1Eeo=;
	b=4Qp0ckwDqZYb8y15NqEVmdMI/ZmNEvIymYVP982I8pa6ZCtZOIupfBfm10v4VOtGAUBX
	 JJylP02gsomN+yl14HEnuwXV3DOfQsSm1AJWNEOyzjQopBrx8fRk247DRboSU0IXTghq2
	 RXbrzWG8wsrQhL1aVz23OOfIYheCKwO+/Ieo+VL2qxqrIdjTbn8B+boQOQU4w+NyvViVh
	 wUKCD3KETS7kVqBd1iTiZch4vY989kcJpVDdZThHnCQpJfX23hIw1tpsWUijWrhM6vp/4
	 2Gpoz4x6vu3oJhu2gtAgO5NTeyL+jp/BhAbck9MdSMjxXhxBMAyR7Q0slaQsnqS/Tbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nyLmAZYb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="D4/LhP7y";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEE64606A324
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:57:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEE64606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nyLmAZYb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D4/LhP7y
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8tU6t3215759
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:57:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nfkpJEr/mvx4x9cyTgveZK4WFxde2Xt+WmyNbuM1Eeo=; b=nyLmAZYbNYoTcD1K
	xWvj4taTXFfHBLDxBMhqCOBBLnvhyOhBqXx6deOxXCx49VyR4GpEnVa3OMzSXFA9
	PU7ogFotAHdpdqoBcgAs1sNq3JjoJVA5JgHeJmLJ7QYCvnDfkHtUlWQKG9qKgiAO
	PDY898ymrqFyrVJfEX31RDk4rTb7Kme5LS0zG+xBsZ+lS1oK/D9RxElUr7EUpoUa
	T91m3qx3HDyahrouc8p/IZxLyrqootoloAGr0Aqcy/RWVY+koNaq2etmrIfNC6q2
	NSZSkmL7bnFKe1XIbrsSBgDUQVJwXfq2LgJEP0Dwayz+zMlbY7makxHx7oY0ttbi
	DFEZhA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gtwxa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:57:39 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5602cdecf95so681691cf.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 02:57:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797332258; x=1797937058; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nfkpJEr/mvx4x9cyTgveZK4WFxde2Xt+WmyNbuM1Eeo=;
        b=D4/LhP7yH1HncD18QVLZX4ZtEEIwKfLkNMO8p/XpYQc1zE7jMiy6FCajDWCi0bSEzq
         iG/VZ1Ge14fLVROW/ZJEp0D28orJ7fZOvaioEDbPKknQ242ceFRDgQm5e5z7qKmE7FjJ
         41pCo8VK10HUAjDbHcrEJay4q8A0qIb5i3wvbGoHMoC7R5G7nuYQgZsk1lrD5wwn7XHb
         7+7pYw9FuMDH4QkTvLf9mlkuIo6V82n+n1FVhgjY++H6rP53PmMYrLxDXp+trysJeJog
         5Z6ZrdDRg/pwxL3xpWsL6ukJ34I5e2Dj7Xs0PDOddvW1aiE6o9piJa0iObodEnChJHnz
         ZPcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332258; x=1797937058;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nfkpJEr/mvx4x9cyTgveZK4WFxde2Xt+WmyNbuM1Eeo=;
        b=Gkm0AGgiWSV1jEY2k9Y5I/p4Vm3Ytef0R3Hn7WDrV6JH//z2YUCyv1ri1nxQe9ULsw
         Ooyx8lOlqg6KwA5/q/quBYPpCQVrzjsrvb01ZNYNMAncTfyrMCKepfUAP30+8ajv2Nx/
         HO0TZ24nTYRzU9PKYSctIEZIUNKlBnALE+MX/oO7SEO0eSKM6PRgZA794FpnetApTMKx
         4RPbeoNkLhh+u+I9ntNDkUUd1mSPvoF95NSoBOqfH7wViqxPPIUCEQCM4p7fka2Y20XD
         /sx/I4BRaLti2dgLjO/p+n53EdZPXPWa3524tuRI0M56a7/WyIDuND7T27c3GK/LDL0h
         uFzw==
X-Forwarded-Encrypted: i=1; AL+hErHiSUrDLXsGasl8QMP7Fpt5jGAs1BWYz0Ar6oAFLurfNueN8eYsqB/UCjoU89HATdNSH44n7xDVqZNL@vger.kernel.org
X-Gm-Message-State: AB4q+uGHVEYekduE4bHeMj9urNEz4T1BDKPeXcASysQ6czgKB7gztFlF
	bPY1Pw4r8ey1bO1tzPt7EwqMVwDJrbyV+jsQlkeatP5tKkZGiONWBX/046ZDC1MYn5FpfL8I98X
	r00DfhDw3/xk/x0/Fe1tXaP9uM7uvVZKj3oE0b0XYpvzyIZYKwRLaaSIDFA7JsdKq
X-Gm-Gg: AZFdTZdDj2yd/0mS78XZ0Vuf1r7QheDKn5lMz6li8/kCr0rrtMCDTnbm2/mhFyWUcmy
	8Nzvug/QxykbNo9yXUlh+yHdOeVD4xtQNsgUE3tIGQFlPrvecCejPOPKyh6Ci47GDYPMxiucH9M
	vkoajGShdsEgZB5LBp9MkUOJ6xas8PM2Nqs01WRn5ifhiwKoaT1V+/VcFhomhf/H4BCzta3XDPF
	Fn5zkhQnPXsXFqPnKSYnFJxRQgSwMNkiFsSQFOYwOQlxo4QKMYAbmHsmRJpVh2MxYCVbJmVL+0C
	kC+yPXxqWZzbnrB74OWCH0KFZ9AabSvYA/kcIP7XtPC87JHO5Vs8bMzTUNpcf5SxfE8KIeSH7XJ
	2JUeZkcwklNgy+kJOkkt/Kkwo5CoXpWeXncxygfBZDr3c7xSWArQn6L61pKms3RVc4vNtw78=
X-Received: by 2002:a05:622a:e48c:10b0:560:25fb:d98a with SMTP id d75a77b69052e-5603014eb19mr31108601cf.2.1797332258137;
        Tue, 15 Dec 2026 02:57:38 -0800 (PST)
X-Received: by 2002:a05:622a:e48c:10b0:560:25fb:d98a with SMTP id d75a77b69052e-5603014eb19mr31108151cf.2.1797332257554;
        Tue, 15 Dec 2026 02:57:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657363ecesm45424866b.2.2026.12.15.02.57.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 02:57:36 -0800 (PST)
Message-ID: <a1894d6f-d310-42cf-9860-703ddbd60133@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:57:34 +0100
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
Subject: Re: [PATCH v5 2/3] arm64: dts: qcom: qcs615-ride: enable ethernet
 node
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Yijie Yang
 <yijie.yang@oss.qualcomm.com>,
        Yijie Yang <quic_yijiyang@quicinc.com>
References: <20261215-qcs615_eth-v5-0-9866182bb24d@oss.qualcomm.com>
 <20261215-qcs615_eth-v5-2-9866182bb24d@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-qcs615_eth-v5-2-9866182bb24d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MyBTYWx0ZWRfX5spbAqFtzasd
 jUYQu2SItLxsM75FOXKg4x3lYILjRGx/QVIkRRMWr67D1ZuGSk6pCGf1wzBEZiMNFd6cebGj4V5
 ss6/c2CqONtTBGrjMc8AfHXaZIEJccQ=
X-Proofpoint-ORIG-GUID: MPBnVJIZ8uuKAfE88jz19Yfvw3evjg-u
X-Proofpoint-GUID: MPBnVJIZ8uuKAfE88jz19Yfvw3evjg-u
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MyBTYWx0ZWRfXxn18eIrfpnUp
 R49yLnym3vGddbxbW5K4S7XlFKMoz1UX9JywgPXUgHFj2WMNxEVxgH7mk4nV/HzupuI2i1pC9lY
 M64nzCJpIjQrAZBeY6d4XnUw96FrTW/vhVUJ1U1M6m0DNYz5sNkXTbj2JeNFLOK7JGGx7fJEatq
 0Za76lkMYRzlwis2zGWvqimi6egKqT0q9BkNJIoABL4pXlIHaryv9gKfgBccA0aFS1ArBAuQSIl
 8/BVQiTN0XRchyX7xmHJuE62m0/r1byQQ7/pSr6ws4ZG8SjXcpxJ2EGTk9kd2lZzaLqtyY2z+5n
 uybSPAHtdpWCW+/x7krlwCRvxayfdBWcILWWjfbGy5NhqYMOgLTKrhNR+MkvZSOKk6DKFr2WHM7
 4oPi0kIOd5yMhNWiLxkLR2HQTtcghzbjZ+0t+zZMxTfuHEdnAro1nXpovZKMvTS2Vi8BevbiOhD
 PoDWZ1BU3VlZNK3Xf0w==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b211d23 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=MR-o3SfDeBAtyNWsad4A:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150043

On 12/15/26 7:23 AM, Mohd Ayaan Anwar wrote:
> From: Yijie Yang <quic_yijiyang@quicinc.com>
> 
> Enable the Ethernet node on the QCS615 Ride board.
> Configure the RGMII PHY and the board-specific interrupt, reset and PPS
> pins.
> 
> Signed-off-by: Yijie Yang <quic_yijiyang@quicinc.com>
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> ---
> Changes since v4:
>  - Use level-low PHY interrupt rather than edge-falling.
>  - Removed MTL config and pinctrl states already defined by talos.dtsi.
> ---
>  arch/arm64/boot/dts/qcom/qcs615-ride.dts | 48 ++++++++++++++++++++++++++++++++
>  1 file changed, 48 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/qcs615-ride.dts b/arch/arm64/boot/dts/qcom/qcs615-ride.dts
> index 142dafb04324..56a226906b6d 100644
> --- a/arch/arm64/boot/dts/qcom/qcs615-ride.dts
> +++ b/arch/arm64/boot/dts/qcom/qcs615-ride.dts
> @@ -346,6 +346,33 @@ vreg_l17a: ldo17 {
>  	};
>  };
>  
> +&ethernet {
> +	pinctrl-0 = <&ethernet_default>, <&ethernet_phy_intr>,
> +		    <&ethernet_phy_reset>, <&ethernet_pps>;

Wouldn't it make more sense to bind the PHY pin states to the
PHY node below?

[...]

> +	ethernet_phy_intr: ethernet-phy-intr-state {
> +		pins = "gpio121";

Please keep this roughly sorted by pin index

Konrad
