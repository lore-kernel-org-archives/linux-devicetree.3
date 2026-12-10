Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933055;
	b=QYcPe391h2vzMXy2SIaP+IMNh50eGYmPCZdu/h+2FjuevRIqrIMViLMXZgeYmwLajmUg
	 4YQtBBd4qlUbzGqB/TXpUWr55EdzzHGpCKmebvyBT6WGrXlkQ2IVnA3Yu4Prfp5769QJV
	 9Kim/V3aySwIXb8Gv58G/zXIgpuLebnBYV52Dt6Re/KXpZ7PG3efOwvgR/p5dig+l2MTC
	 vemDOTyy2c61SHQwXFNeZCDwpLBmW2D1gJK5euecrXKanYDn82ejOUaXWFjQTktMqN1ga
	 ouTp3/XqX8v2NCxHlJAHe7Kh6AWZ9+7C9BXUGZa2yMRAccwSOc6EK9VPu2bD1Wa8png==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933055;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uEvIyZeaG2ozLSUAkBhrmQtX4Tw/VTfhYGz3FJyHh3w=;
	b=SYgfjphtB0BjVTNNN75rYIi8mc6TL3BsK72+gk1nr2J1eDY3BRFHSR4GUOMR2STus5nS
	 hlFhgmcBPjpuU0KsPSuFpGfliVV0yWiTO6sU+gPKtI3nx4borS3mGt3iRjJqZ6Lf5rI+I
	 30tvdbp5PrFxrn7F5UmyhKF3px7b8J+ns7E0BVvdX/jTehd6uHng4sbotVQzSBVGawyST
	 htS4+8qSZZFf/HYc1U6rbXfUubCx9I1xJyHfOGMIV5yo1fD6sywr7S9/rD+I8Y4ihHLta
	 fuyt9EUEhetixMjsSY9ur5PW+73kf/8u7w2cAwxWG/Wf2qE0d4gJfUKRY8fJPBmYX4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YOb5ffQ9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ReY7QMMx;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9AD9606A6A7
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 20:04:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9AD9606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YOb5ffQ9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ReY7QMMx
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAJjH12283112
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 20:04:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uEvIyZeaG2ozLSUAkBhrmQtX4Tw/VTfhYGz3FJyHh3w=; b=YOb5ffQ9iur49UJV
	dFFd0MT4waU6773fl6QQRT5vpZfiCp45p7tx6csJHINu632zDA024HDfkKbPPj8g
	4eJaLJ028xJcxeIHaj9obzgniw5dM6CKY4KX/KSYLwbQjT577UonrUEwm3PC7mwF
	UnaO4WvSZOlLkKZSPc6evOECECmEkWZ+zAkaQ7hRaWncomR5K5+MnY4dgDCtFrMk
	JB3kW9nCbP1Rrl5d1qs9cLplfV0WbZfoYe+mcKo/+BMreFF3+cvVBMGVaJH6D/xx
	NWCK8h1loGie2lsi7qcwwfqfNvlbnK+sQG5fik0Gqo10Y1RT1obplrsAyLOtUSzv
	UXWPnA==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1r4w7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 20:04:12 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f03bf163d9so66466e0c.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 12:04:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796933052; x=1797537852; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uEvIyZeaG2ozLSUAkBhrmQtX4Tw/VTfhYGz3FJyHh3w=;
        b=ReY7QMMxd0I7CyPXVQ1cXyNX4NlcLMMBpoOvbq2gbOjSoVJEPXa5n/WSY+ys1mJMsA
         fwvrKPQoqKIiCkcN3CjTWLqkRw6i1ieDuKUrYjMTkBfTugnbySEOZKJUVrcUyuouB4zb
         AOMGdmLP9ob2DIQM27gtGLAtcpP9bcIemxkGvN3U+YVwRYBcWUv1642OYOYCvFnHiEHL
         JwcjPE9SMXHwBJr4ooNY2vMletJ1s6wBcncqsmFE60CKTc7wA8sgriWPYtVf7HVS2xt3
         8J6dcWnUxVSrk1o951yjD2+bLqDPPcEQw8wYkVbo/WQyJd5fu/0DTlQV9krI5iR5GYGz
         oi5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933052; x=1797537852;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uEvIyZeaG2ozLSUAkBhrmQtX4Tw/VTfhYGz3FJyHh3w=;
        b=qMdZ9ALjLiI4r1K3XkpDWGeIYIT3dC2ndDGZSuvmZiWd6qozBSg3CZ9XkB8G9EoPoc
         nJJ9XZSogE6laA0tVY/ZM6cNP2OpkiubZFNKoC/tKXbnvarhmqZuZ7QqihkYVf9TFtSK
         jv+p/2laiVM6Wkm5Y9wUs0nkbPTC1Xl2fVp0rwDLEMrXAOhqNzYW+YKvvKi9PXYHLQnn
         7H3luQCYY04eCEBU5UXTIdA904WJKTN7VnBeeG5ZNTCHiCGtbwB+VpMievr0g4Fe7F3J
         NsMdQZO3+c+WXLIJm6/YQTbROe6spRo/H9ZeKT2aYnwBohrtBAZ5CUZJC4c/FdM/0+0G
         DMIg==
X-Forwarded-Encrypted: i=1; AL+hErEvrEYUCdKV9p+SMkSyOJPYKiMHtsXaAYLMgD3yEnf3uu+l9Ieij9rLe8vhZus8wjf4riZcmVIK0RTy@vger.kernel.org
X-Gm-Message-State: AB4q+uHCFN0xOy2RlvDVdCn3/95HTTNr403mG6nfaPCD0qRDWj9GL4v0
	JTev+oCxmQVfpd7+S5G7vj+nVcxfeY1pp4RPMQRCNrs9kYqgAXZPjKw+KLyx3K7xd1eRbm7e65Q
	sHh8moLO3mxSEqJ48OMwxyH5isAhPeSoAB31dw4jcei3n4d5Y+61cp+YGXIF2IyJmBtR1vNNA
X-Gm-Gg: AZFdTZfBJ1/ZBD1QhpuBwulhRH8OeRr0BnqUMX3dkh4korrmIjF3CRdpD8N3VhGaNky
	EtOjzX1okAAL1rKYQyldDxkog9oYLowtaOI+J7etuxwL7FU8A5Yp1bhhjyjsNDaDzFBfZBlKxDa
	NnUFHIOI7WLGKgciCaJ73fnV1cvUcwhqXOWalmLii1sU1ExwOeKvVYfKUFC8SLn5D1hKjy2JMrA
	LRwf9nIvIRmnJff290d7puYFBcN/fL7tMl7TumGGwGzqhWnbkXrQBHpQYWUUMe7QGFGmXmchDK5
	JGjK5ZlVHmqYKZw7EmXdm5oJ6aBTfMKhkw7RPzB4j00NBnEKyTQG3403kEzqNttWc+96cU7q/t4
	aMknALjRWZiYY+OPYb9PAptSiBlYymXWmEFstLnFjUHjfUyxFbd1AN88trH9Oh0Ni/i+tJ14HYH
	K4LJoZ
X-Received: by 2002:a05:6122:1b8d:b0:5f0:4f22:b3d1 with SMTP id 71dfb90a1353d-5f067627e29mr513269e0c.14.1796933051791;
        Thu, 10 Dec 2026 12:04:11 -0800 (PST)
X-Received: by 2002:a05:6122:1b8d:b0:5f0:4f22:b3d1 with SMTP id 71dfb90a1353d-5f067627e29mr513216e0c.14.1796933051271;
        Thu, 10 Dec 2026 12:04:11 -0800 (PST)
Received: from [192.168.1.73] ([92.247.57.178])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b33eesm493947f8f.9.2026.12.10.12.04.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 12:04:10 -0800 (PST)
Message-ID: <1037dcaf-7882-4cb5-b657-74b78b60506e@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 22:04:08 +0200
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
Subject: Re: [PATCH v2 04/10] media: qcom: cam-icc: add the Titan camera NoC
 driver
To: Bryan O'Donoghue <bod@kernel.org>, Georgi Djakov <djakov@kernel.org>,
        linux-pm@vger.kernel.org, linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
References: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
 <20261204075339.4077387-5-atanas.filipov@oss.qualcomm.com>
 <bf1acd88-83bf-4c33-aa81-d38ac66285b8@kernel.org>
 <VhaApUrTce8IjChhMNRVhH2euM4RlULBcJDzeapZYpBbqGBMbQ9DNe38EDmmJZsiPXlPv18KtXaF9lCjxCFMtQ==@protonmail.internalid>
 <e91858b1-0282-4165-8f51-b9e9e60ba1a8@oss.qualcomm.com>
 <9769e77a-2d00-424c-a131-b1295dc31f37@kernel.org>
Content-Language: en-US
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
In-Reply-To: <9769e77a-2d00-424c-a131-b1295dc31f37@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3OSBTYWx0ZWRfX+E1cdl86dYjv
 4QkGGto11hwEoITRzKi6CxrOOO5way74IQfhHBipvADnL5xFpWPaPgxH/RODjh7+ymy7GzqMpLw
 pdNlkPiIC2N0WKLkg7E728UX0vAageWezdEc6hzoJwNpG393vNDzCOiURMu/zviKg0+zNU2s9+e
 V5aA+NVS8XYNcoRowQfNLg317gGhQkbw9mkHHoPqCKCYmL4LEAYoYQHiHjK+5urxznnlz3aFzs6
 uQt08JtMei2BAAv/D/7wHH8P52xC02bIQ3JQayU4XITK3ryhayeXI50piBcsQS9U96B1j+fvx06
 ZmMcxOz53F3B+8sm8LTpw6/1vI2NJfdl3Xq2vBkyubae1HBXn95J2/kOxHg1ZfXWhmsjIN+ycD3
 LCgqq0raEUK0oEYgir9ZEUnWAJMtsMmFkZoxbYRBPfYSKlO6YopEu23vfeGHLcx3fJ+7JOL+/3p
 NEgeiX/UBKFMHhm4oTA==
X-Proofpoint-GUID: 6vD0vRb4zGMewtBmS121nKn-JDjT8qsK
X-Proofpoint-ORIG-GUID: 6vD0vRb4zGMewtBmS121nKn-JDjT8qsK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3OSBTYWx0ZWRfXyCd7Ee77PNof
 CfzhDHm8zfS3eXn8jvPuQUsBDbf0sZbWMuG8tfuN5fag7zBzWk15f/4bP0gWFQjP5bQI4WBaqYV
 sgXd3KUx41pchIUIdk4B2hDxgTrD0Vg=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1b05bc cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=ybD9qRDIDfZaXNPQ7Ca20A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=gNg2H7namlsYTx3cWDQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100079

On 12/10/2026 4:08 PM, Bryan O'Donoghue wrote:
> On 10/12/2026 13:33, Atanas Filipov wrote:
>> On 12/4/2026 2:25 PM, Georgi Djakov wrote:
>>> Hi Atanas,
>>>
>>> On 12/4/26 9:53 AM, Atanas Filipov wrote:
>>>> Add an interconnect provider for the Titan camera NoC. CAMSS blocks
>>>> vote bandwidth on their camera NoC port to DDR and on the camera AHB
>>>> path. The driver sets the camera NoC AXI and AHB clock rates from the
>>>> aggregated votes, and the rail level through an OPP table.
>>>>
>>>> On every runtime resume the driver writes the static QoS settings and
>>>> enables the camera NoC error interrupt.
>>>>
>>>> Signed-off-by: Atanas Filipov<atanas.filipov@oss.qualcomm.com>
>>>> ---
>>>>    drivers/media/platform/qcom/Kconfig           |   1 +
>>>>    drivers/media/platform/qcom/Makefile          |   1 +
>>>>    drivers/media/platform/qcom/cam-icc/Kconfig   |  14 +
>>>>    drivers/media/platform/qcom/cam-icc/Makefile  |   4 +
>>>>    .../platform/qcom/cam-icc/qcom-cam-icc-core.c | 670 +++++++++++++ 
>>>> +++++
>>>>    .../platform/qcom/cam-icc/qcom-cam-icc-core.h | 127 ++++
>>>>    include/media/qcom-cam-icc.h                  |  26 +
>>>>    7 files changed, 843 insertions(+)
>>>>    create mode 100644 drivers/media/platform/qcom/cam-icc/Kconfig
>>>>    create mode 100644 drivers/media/platform/qcom/cam-icc/Makefile
>>>>    create mode 100644 drivers/media/platform/qcom/cam-icc/qcom-cam-icc-
>>>> core.c
>>>>    create mode 100644 drivers/media/platform/qcom/cam-icc/qcom-cam-icc-
>>>> core.h
>>>>    create mode 100644 include/media/qcom-cam-icc.h
>>>>
>>> This is an interconnect provider with bindings under bindings/
>>> interconnect/, but
>>> you put it in drivers/media/platform/qcom/, why? Maybe you should move
>>> it to
>>> drivers/interconnect/qcom/
>>>
>> Agreed. v3 will move the driver to drivers/interconnect/qcom/, with one
>> data file per SoC.
> 
> BTW what's the test metric for this driver ? I'll be testing it so I'm 
> wondering what you're proposing a pass/fail criteria for it.
> 
> ---
> bod

Hi Bryan,

With this series only, there is no camera client that votes. The driver
can be tested with the ICC debugfs test client
(drivers/interconnect/debugfs-client.c, build it with
INTERCONNECT_ALLOW_WRITE_DEBUGFS defined). The camnoc node must be
enabled in the board DTS.

Pass criteria:
- The driver probes and the camnoc nodes are listed in
   /sys/kernel/debug/interconnect/interconnect_summary.
- A vote from camnoc_jpeg_wr to camnoc_sf sets the camnoc_axi clock
   to the matching OPP rate (clk_summary). A higher vote gives a higher
   rate, and a zero vote brings it back to the lowest rate.
- No camnoc error messages in dmesg.

Example:
   cd /sys/kernel/debug/interconnect/test_client
   echo camnoc_jpeg_wr > src_node
   echo camnoc_sf > dst_node
   echo 1 > get
   echo 1000000 > avg_bw
   echo 1000000 > peak_bw
   echo 1 > commit

A more solid test needs changes in the CAMSS and JPEG drivers, so that
they vote on the camnoc paths. These changes are not part of this
series.

Thanks,
Atanas
