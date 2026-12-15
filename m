Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345744;
	b=guHZgkuecW09xDvi5NUgrRwsvELJ0HUIuYE7gBikWCVV48B++0SlP7fOspQAZvL828o+
	 eiOkmgQpWNX2RFfHzEzSswqfjbPBxSChubULWHC8Or+PkS07qofbydokIovNLljsAodyr
	 03JlaQyQ0DVUIz/TTs5a63neQrGLOQQabkybcZGs5jbChx8e55bBNsVKtVhplY90ooreU
	 ju7EsNVOcLvdvvP+D09ApdnAcc6QKYBGXtP6n9zCfFSxakWjjseQ47oa6AuOF5KxvTAqv
	 K4C9zropWORVDHFYctl8dNLkh3fFlpCj9o6EcBzzPxqy6mVoWvMiyWkFrmQhZ0/6OBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345744;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gfdcRrknGMHLYJecgY7tI7rf8vQddTW3OeRQtGLddlg=;
	b=xvHlyMaRjEKjWq43GFjL97nEF9uIgAYnAsiNT9fph/Mvy9iu3rgsa8GQ1yU1CGIVgIAk
	 SIgWxZQiMwRiTqYp1LrDS9bqaUceVnMTf356Yi9Z76B5zGrZniBAKy4jHaiKTB4pPciPv
	 7TLh7BpHALMi/Yn64zqTZ/OTgkV6m9Qk798h3SMNEkH8jb6JSgqfWXRMuOEGLHFQCH78J
	 qCMJEOUN7LhVXaH9U/rz+Zv08XsPSH1PcVp7Gp8g2850LtBbsIwtEIPsD7IcOlUXoYo6k
	 E8447SyThn5iXfI54AA9rMdgXAsoe/lgD34FEPkjTTaGqWaAytSQRGCAjSlirylNObw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B7+H6g2Y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jtlYPrUF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B02B6606A322
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:42:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B02B6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B7+H6g2Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jtlYPrUF
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1fHW4091065
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:42:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gfdcRrknGMHLYJecgY7tI7rf8vQddTW3OeRQtGLddlg=; b=B7+H6g2YHiMfwNSn
	JK8j4T++Ms8UtKUq/WyVGdslGejB+P1rCXEF5NSd9xbKPZtgZmSmxpPGEUYH51yG
	H3GeEKwA2HJL+JCLrJY59zmsCmRp3k4DVKraNmUC7WhCglP6f26VEjchw6kruBvJ
	E52yhp4QYtvM3tlMZocDhdxUowT/dJ8U0cm24DvAsnZo1fOqiE5eIFQStgeS4UwZ
	0rcNX229IMf50mdGNxdOTYbN9gLo/9Kf8UpYcP67j0Pe+sQ9IQ3EPOGYx6K6paeA
	pPmf+fsKFcgAzLxg6NUd+R+kZ8Bm6Wulru/F0Vx3DTZgoQFvTYCPm8z4Dp+p+pm7
	lPuHAQ==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sbvb0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:42:22 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99063f4065eso119612241.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 06:42:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797345742; x=1797950542; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gfdcRrknGMHLYJecgY7tI7rf8vQddTW3OeRQtGLddlg=;
        b=jtlYPrUFKR0h6WFktcgMkGc/sW/xl0WlQLmGz7dVNLx2ihqXDtgxNnG8LEaq+8TFqH
         y8YZjEXCoTjzeyNggDMougukT51438h0Jb5qIyh3bzpOKaAqyfwIE5osR9ZOs7LX9Orh
         S5PV7S+A40gIC2k3aAppB2VIGZCN12rOy+LChz6RWNUuG2VMlVnjkn28iQAOCGZzt734
         7SRMygHBBtp4n/wpKCA5NA9F3Dg4yFEZiuk1Ch39R6YX9j9e3VMuo8GvI77rv+pWPUAk
         JJDhgDtpJLJwO4QZJHpCH8ueAJ2bgAfcidGalR6xyACdKbkty8w0MNtG7LraIGUkUDZz
         Wtrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345742; x=1797950542;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gfdcRrknGMHLYJecgY7tI7rf8vQddTW3OeRQtGLddlg=;
        b=kTkdq+wsPJFVTLHxQ8n5ZqbDEB4/jqDXJim2zjEfAdAVbnNMebz0ukK3wY1qH6gdPg
         QXyat5xDUQX3AOLtnZT4Cy6x314zdW9pLmRXk87xksqZY1nj5G1Y7ZZTCony3icp5Pcp
         x2ipH40hqFBA4mkrPir2rBrm8VHd9kiQqpnNkP7YWIEJ6FfNsD73HPAMDc7eo5x5cK53
         NipnWz+In4miMsiU2aLw7l+3/J3s5VMolqpcgwd9KFBX0qEsHOMSVTTbjH4bWq8Hm16V
         ue/ZCtwfTTc1QtSmCkUOVKeKTsu1eSq2Fj/0ux6Yf3JFfsSbs3SUKGg8Jmy46gZddrnM
         9MYw==
X-Forwarded-Encrypted: i=1; AL+hErFuF3FcfTXb8cJ6Ixg12tW1+HoQ89DLWa+X7vMebUFfEtY9P7iOeF2TdJFKecnqFCKPKXQo0Mg6HWjz@vger.kernel.org
X-Gm-Message-State: AB4q+uFiqgfszY2b2nNCgwAWyGFKE2t+sbk9tdowLgudQ3CxFQMXxMWn
	fElcXgVkJuWM2rNr1IQG8Md7pRWtXePL/RwAz2ztusQyYAY9XlbsHcHGzKEWWnhL+ztfJggL57Q
	J3MT721WxXgv3EATslKYSyG/UnBj3RnHC9BxHhCnsOY/9aGI0LWw9+igNj13l8D/f
X-Gm-Gg: AZFdTZcxvbyolnQ+bB+UudAny58cgFibLsVLIoJP6SAOsOyUD6pgSaYTKTKE+uP6iYR
	w9sVQAcRkloIV+DAdCOP0C2TAPL42G3kdBLBQmz3KmgSaVPlTQt7eQxaQHEbQfehr2AYTo0ew05
	ZnrfaeDd7FF9wKqQIOK7V1QW0sHUoJK9Pm7+GAFr6U1aOte9vrUCHoHKJjRuBBIhOBZ6XAdKJhI
	DuXkDFWL+7zdps5r3/CJqr/kOQn2rmPlks1LfPBH2yFxhdTnM/aI7jKqg68OXpS25WwkLtqsyrc
	SY4JdM5FRcQ+XZSJCp4EXa7CP/pwovWUhW7L+wwJR/q7IptMwm66YaCAMY64l4zK9lBYvb/Xc3e
	toj360v89RzkbCPgCxv4SuZkIEzzbxvkfbINlD3uDlYRboGJ9KOesydjEBYkODrGZau5e61Rdil
	sN9Vtj3rtCXKoB6KcMTl65oj3wKy5IVQzj7mU=
X-Received: by 2002:a05:6102:390a:b0:7be:37d8:1567 with SMTP id ada2fe7eead31-7db8e1889f3mr4462507137.10.1797345742205;
        Tue, 15 Dec 2026 06:42:22 -0800 (PST)
X-Received: by 2002:a05:6102:390a:b0:7be:37d8:1567 with SMTP id ada2fe7eead31-7db8e1889f3mr4462484137.10.1797345741674;
        Tue, 15 Dec 2026 06:42:21 -0800 (PST)
Received: from [192.168.10.120] (146725694.box.freepro.com. [130.180.211.218])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e8f59f5sm3897593f8f.29.2026.12.15.06.42.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 06:42:21 -0800 (PST)
Message-ID: <152f0fb3-817a-4498-aff2-3a5594117d9e@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 15:42:20 +0100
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
Subject: Re: [PATCH v5 0/3] Add Qualcomm SPEL powercap driver
To: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261211-qcom_spel_driver_upstream-v5-0-0224cd457550@oss.qualcomm.com>
Content-Language: en-US
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
In-Reply-To: <20261211-qcom_spel_driver_upstream-v5-0-0224cd457550@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OCBTYWx0ZWRfX4BDuIttfL2eN
 6i/e94zaRZkbH524ivjohIPhaVWkCnEe9m5EsX/etmZt0t06vf3Xodw/ERcnZdDhSIk3j6gbjwc
 LkuUGRAgNTMaAK6KaLDwGlInIIlqsnU=
X-Proofpoint-ORIG-GUID: V3l5TdwkKYbg-PYiI0hAvCsARGEprh3g
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OCBTYWx0ZWRfX2QVGPb2zyOcZ
 Cw8967Pw9WQwX64JIEmfP7cCa5DBkOK3ah4txt/pADyrOG6TGjUTEqUe0PJzVPSZwI3vrTBJpNB
 nCxZiCv+cOxhahvuf69ixgiBpKqGKQfmb0ZTwdsz1TJS4WkvIaFOMpZlBfeoBCGGez6PRUpb3ow
 YJUJQ6UeuF3zXrTvp0FAWBROEZFUXsmFVJhgfF26Id/jBgzKdvpvgsVO055w53YVjdW6gNvlIlK
 Fn/0jYTU6EYomiNYgqf5Ugb2D6kCLLHvoeGTE5Tt/Q8DVkAGA5+WtXnUqZ9fE8ufvDqnZHJyaNf
 BcxU9EPKDyT1HB/RN++YKN8SEDEBOmdlH9er+vKwZV1js6BrbpT8wwiERjl3Q9152NtCFHRscye
 tvpwaXkZvfq/dBW17kKmVLyzG65dFQ==
X-Proofpoint-GUID: V3l5TdwkKYbg-PYiI0hAvCsARGEprh3g
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b2151ce cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=uw/3876vWhRnNVL35W6mqQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=PRzqslDV_4ahnDttGUIA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0 bulkscore=0
 malwarescore=0 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150058



Le 11/12/2026 à 15:18, Manaf Meethalavalappu Pallikunhi a écrit :
> This patch series introduces support for Qualcomm's SPEL (SoC Power
> and Electrical Limits) hardware, which provides power monitoring and
> limiting capabilities for various power domains in Qualcomm SoCs.
> 
> The SPEL hardware enables:
> - Real-time energy consumption monitoring across multiple power domains
> - Hardware-enforced power limits with configurable time windows
> - Support for up to 4 power limits (PL1-PL4) per domain
> - Hierarchical power domain organization (SYS -> SOC -> subsystems)
> 
> The driver integrates with the Linux powercap framework, exposing SPEL
> capabilities through standard sysfs interfaces. This allows userspace
> applications and thermal management daemons to monitor energy consumption
> and configure power limits for optimal power/performance balance.
> 
> This series is based on top of the powercap hierarchy patchset [1], which
> is already part of linux-next.
> 
> [1] https://lore.kernel.org/all/cover.1793666444.git.daniel.lezcano@oss.qualcomm.com
> 
> Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
> ---
Tested-by: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
