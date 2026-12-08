Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725434;
	b=lhjaru7QeGb6mAC683m3Axba95Svt4zCPIEvTwurQ4ffOtEg8TByXl5Tj2BRE/Xb1y3N
	 w6vbETU8T8Azl4ey3phaSvXsdG59bUhwtaNJ9iccOb9zjhhx4ifJaelgS1wYdmeuWkweF
	 sMU6DQnS9cofGE0I4dyR+zdubDVVbZedidy6KJ0Td9/HtTYSmw43sIJZCTgd9bJhgdm6b
	 bSsRsPdYtrVeXpU5R/0SUxucVkkLugc5ciYEacmJyfuPlGgSccBpU+UZ2HjXySRdO1SUa
	 ARt1g8JQUHQK+06eNq/hkPo3mC9vOW/nfHAB5kvGD1dl/MEG9FP1HJZPmGAz0jwN4ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725434;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ivZd2e2TbWfCqOM9hkLB9bXl2SBTFef0X7NHcULFYZU=;
	b=NgtD5Dsz4kg0Ko5ntHsAF4EN3pi8oFJHnuWISGQpdCNJ3PZfX/KEifAQFW7aCDHrTmu6
	 RQZ9NA1uYbFPbErrXqOryiR+6Ui920kP5uX4GbBHL+ydELGqOibDHcyED9z5M59yq4xxL
	 ndQfPOJN13JgXVNTxOj7Ojqp8UJRFOYbBhcx1uZhyxi4bccSa0Z1bIsl4HSAW2k7qQybI
	 RkREKIwpEdN5TLEu/PYJSdqTF/4oyP+pFR46RDJdCBCTmBRF6KHiZaUHKFQxAdEp02Jse
	 FbeT7oJBywZiVhDntNoHDfVnaxnfWis9Fn0io6uyEYJZJdTsyaRTO6mN439yDxMa6xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mrk2FCeP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DeO0vo1G;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43CBE606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 10:23:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43CBE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mrk2FCeP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DeO0vo1G
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B87ovwJ2448699
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 10:23:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=ivZd2e2TbWfCqOM9hkLB9bXl
	2SBTFef0X7NHcULFYZU=; b=Mrk2FCePW5cHKIksE6FG54jY7UixIUWAnqM/MWP/
	F2lYYEb48Ye7BwrFcUQFdK3V96FSnqsNOQMBZToqehCqAYHQPAdWSbvw7RIooP36
	fiTIw9Zb/+RiporaLtpFWoF6cug2jCMi5F6EDLshXQFqLK6NwC0oVPuA9jfFMMiP
	68ZGftWo7ilqjdliLqIPVapMURfP76QiJgZx3n5+IoApDkV9okA799hlhLng78DK
	TnW3izRwrTvpqZKGfX4UT0OvxiDoNAenBXC2hv2IJepAzRQbeqTG8u2ZYAGPgk/O
	NbjceqTuHW/5202B/8EaXBzmrAOvP1PK8B9geAvRIilwzA==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedv68jp9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 10:23:53 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99e0a55e4b4so786779241.0
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 02:23:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796725432; x=1797330232; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ivZd2e2TbWfCqOM9hkLB9bXl2SBTFef0X7NHcULFYZU=;
        b=DeO0vo1GfBjw8u8h7xeTMkuNGdz0BlUwUDntSzgh9PNKmxhOaoYr+7u7E7sW2SxSvE
         8GeBV0IqyFuXn5Hu/bJ5q0gx3GGuuzJx15IJ7l35cZnBTXKvzrIg6pB7Cj8Il47qYamh
         m7KHqvUCoMiiI4OZ10yanHTLffbbm9ioyHLx8eOjxPpQtlB/+2ZXkeDFhrLFF6kptvoX
         g1moEhRwiqImCee/OFk3pKqUESI1NHVC/EKhW7FatyE8CzCL4U/66ZFSHeE1pah2poLz
         6wTB/4BT3T1G5a2Ws0KYSUQotBG8+7LmnJZbE2TF6vIkOV5MGMwuYg4JrCIYRy0Wos/H
         7kwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725432; x=1797330232;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ivZd2e2TbWfCqOM9hkLB9bXl2SBTFef0X7NHcULFYZU=;
        b=uy4LJKx4Ojm7Fre1ifBYyudEC+1rs8ddJNxAWiLllsMY+uvd6dU33JTLaMPmr8MWgu
         lDvO/N++/MGzVPND4xYmNhTcfxRFbnIYHl6sZQhXxrhYgI5Zf899h0CXsbs+Pxv8AuJt
         ZjlAoJab1hNgv3ebY4cj5Cud5Ei/j/rbcZRP7sz4XIBiQI/UTgfQeBGeChczypgmIYE/
         lDVtuuPAq5hz014EC8VxV62ZbAYSlcLpinNr4RwKwcA5qtMbLS6ZoeOj/VK8y8STxLZ9
         4G6LOHKj5ZTTQRq3nIxFdUdwnUd3t2ydmhTHkc/AGY80odn5BRzWF9As6UCsU6VJmyyT
         TOBg==
X-Forwarded-Encrypted: i=1; AL+hErGEBFVpVL8QM+eWqEi9m5xpIe8BA9AqO6MVmmcN2btaPo1a+ULIrIeCvE1ajzNxwFqyMxbPgfKsxJ22@vger.kernel.org
X-Gm-Message-State: AB4q+uG8kTfBO/XX+4ri4/qH7LQQAdyqwmlvext6iR92/Kc//FvBLe2w
	NFum8nYz9AmeFBPKhXN4UYt+/AbkXeGbc4nE9eoHqu3mhDEXmdcwvY86FWqtLTLeHNMCTrsi1gN
	NRP7WrIiSgEQllLZqstvbpSuK3v33HRxZRz6QvPltbk/FibUsWUoS9KxgZ4g6lyFZ
X-Gm-Gg: AZFdTZenaiSUnBtnc/XjbGdgq+9TyeP2lXDz5ic4uVNNR18muv6UjpyPnOkeOEnjcGv
	Sx4hIyDx/Mr3StfR4Bfa+duX2oMYXAd2IhwMfPeq10pAA98Wmkn0l3TmxrAcMqndcRL85ysjwtd
	XxqMgJG+JxheXG+9W2+VPT/nHan+dOpUVR9NDsR5nVZGiGgdpZFuvvCR+FLIFRnJMjr/CaJ7W7e
	/Undv7CH851OUUCf453e8ilihMygn2eH0kGat3WdVfSjxF+cXuXm9qNXsL+RrqJJNt6v18g5BMs
	sMQrVmYqQaD5z7yz5LcfFbBPYDtcalYaE+txeBcrvcyuMmdlsx6y+Xnq0r1ue5MXU6jc6XIpaEl
	kYRiGmF4AwVyhGtIHEfq3OFBTUyOgipwjhRVjQUHN9X8tfj8oO9Qv89/FRXlP
X-Received: by 2002:a05:6102:2921:b0:7cc:118e:7bfe with SMTP id ada2fe7eead31-7daec7a7c66mr10110945137.19.1796725431939;
        Tue, 08 Dec 2026 02:23:51 -0800 (PST)
X-Received: by 2002:a05:6102:2921:b0:7cc:118e:7bfe with SMTP id ada2fe7eead31-7daec7a7c66mr10110922137.19.1796725431254;
        Tue, 08 Dec 2026 02:23:51 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435d9e6sm28980929f8f.48.2026.12.08.02.23.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:23:50 -0800 (PST)
Date: Tue, 8 Dec 2026 12:23:49 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-clk@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 3/4] arm64: dts: qcom: sm8750: Add interconnects to
 camcc
Message-ID: <4kx6jfyrzyqr2fn4igmdw5yvwgq2phj5qcp7bvc44ignovhyv3@flozrx7y7six>
References: <20261203-camcc-fix-v2-0-9c7616480ce9@oss.qualcomm.com>
 <20261203-camcc-fix-v2-3-9c7616480ce9@oss.qualcomm.com>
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
In-Reply-To: <20261203-camcc-fix-v2-3-9c7616480ce9@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: 406LArpbDgOccLYP9_Pzkv25G_oTp4ra
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX4LTByj9gXny5
 MrdusfyED3yT9qyZacxfOTqZDqyf1KN7v5UDTrX7+//tDB/wXeJbIDgs73Qr8sLOPbGckFKoRCR
 flshrWuvK0ES774j/UrxWkxvwLw7RLU=
X-Authority-Analysis: v=2.4 cv=afP0Dhot c=1 sm=1 tr=0 ts=6b17dab9 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=e_6ESMNieJVN7PYDpIEA:9 a=CjuIK1q_8ugA:10
 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfXx2GkANx8ksu7
 tgE0ErrKSsQp78wy25nnJoe/1fv5AvPs8RbQcGMiLbTTM2A0pTl8lmxscLC54Lej4A9QcTBGIfg
 lTWjuwCvGghT5d602e0Gb+52/7Apf30IDouqkG2aAfL7QyFb1eR/u/+zECiaqZB8foY1VpI1qkc
 WAuoxB8BtTrbQBMl/TrogsjvQ/Tb7WFAuZ/p/Ca6NjSiCV4hsZ8ai4gUcb2ho3zm+DAIufXSwfZ
 SC+xFSqlie6/sKJfEulUYunJEbk8gOBBnIzaB4BI7MvYR4L87asbXoInDXlj5rvE/2f9N9vuDqy
 JzjUj+UExOtEJuq+PdeZRVqFe6IT8wCZi+VLueqp/BFDQ3XBhlG2TjDG/t5FaGBIvAZFpuMM7e2
 Kwp3JV1UsT0CR8A/ruHWNGsV7cVD+KZuzT9jULB5bwjn7CLK0mO3oflJh8GXxlETg+ZxOTKP4mX
 exGtHtpzy25cSMdHnyw==
X-Proofpoint-GUID: 406LArpbDgOccLYP9_Pzkv25G_oTp4ra
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 suspectscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 clxscore=1015 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080034

On 26-12-03 17:03:37, Wenmeng Liu wrote:
> Add the interconnect path for the camera clock controller, which is
> needed to keep MMNOC voted for while the TITAN_TOP GDSC is on.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
