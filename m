Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424269;
	b=A/FcQ50/KMXyUDXGmN2rtuWxmMDucsJwiEihsq7q/ljI2je/H3htWk+iE6psVU5jKMF3
	 T6LBrQzBVTBFQszjHGlFrmG59nW/LC1qhI8B0YAtwcuRilRiGZtsaDOoOwC59BeKwFbd2
	 CyeetCm/sFsXM+ianVZa3xkjxYEGqeZvcaQuarFbRjQosF4HbvbHFnd4pFBSiBd/IxHMe
	 +B8wPK5gOY1t5CSw5ueOaLwNvHLkjmK1lNoLuDBk9qGJkLMONFsk4pTl8sM/GI7ekoFr0
	 ptE20gdSbOsNpwMW2fgF3U6GEqtex7F0k93zSqqgP6ibkPhRWQ51UmK9ePHHfuu0DHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424269;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bt9F+HheWaJFr9kYUZONPZ9ECTAnnAlZ0kBnzyD9hmE=;
	b=PFtsa5lCT28+ftpybzvB9eIw8oxpAMA6eF3ry093ZNpegpZGMFn70jLMW6VkfWii+3k2
	 ogn05vTzSLLnuEBn6MIv1oTLlSzQznaT+h1qZL6x0/htdRxp7rTOnRzZyOLaKuZ6nWd6H
	 vMVzB96UWjv6qQM6k5V/nVcXQnvWcqr93L0ujOKyFfurY3WcG2RecNnHikRabGR17HDVV
	 SzIsmStpuQCjIPz7g1gl9Nobd/tuap3j4g0sgUT5bxfGorfUq2xKwSpawvc3SyYARmNQ2
	 AN4jFxriLWzIlqqDVJFdRfhFLzvsDkwYeCggShKKMvuWTSVBQQcJvNsBQ1pQy0EVyyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gniozMeO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HimlT98D;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 909F2606A322
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:31:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 909F2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gniozMeO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HimlT98D
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbNI32030870
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:31:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bt9F+HheWaJFr9kYUZONPZ9ECTAnnAlZ0kBnzyD9hmE=; b=gniozMeOWlRVZfcq
	LgPe3l9rT0fYTmQwl8HpYgwtSNVaOKaMCq39oTMzbtoFo+w2YCnovwOtzPw6lbFn
	oI7bA9EIDQPOE4DfHIkkOjUaVgroSHcbkh+TfOvgs8g5NQGc7iKk9A5ZfPw+iywl
	/+zVy7I8Vg3D0Oq/P7bpUKycjOl0VFQUoBDUVUVE2CyuoiqB9Wb9K6sfVmAU8CQW
	3rPT2UCin/mJYcuoiS0aVRqtP1Y3nD1wJnUkSMu2d5cF/+sBjMMVTV8RbaapppMu
	oBaTkItp0hZTPsFqAoDfGzJe8ti0mqlEY726RL5bPfA4FziFQfXICYcr2gRUluGr
	7+mL3g==
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjjf7g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:31:07 +0000 (GMT)
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-7ffe90b2cfdso496401a34.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 04:31:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797424267; x=1798029067; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bt9F+HheWaJFr9kYUZONPZ9ECTAnnAlZ0kBnzyD9hmE=;
        b=HimlT98DpgHKCIHDURuesd7+xI6QCTrQrx1Di88tlUxqUdk39lS7w7Yb+vL6IoA3s3
         4SYJJeJMOaGFPTjazbu2OfupYTAYd89vQSMR7zNHAgKlNaF9Ld21QTAJ9jJbDPAXv3eu
         JNGNb7tF3kIUaYYqADJusWf/9A0IDlq5kyEO/7wZSyo52qnT2DHKkM1l8dnIDNbnurW+
         6z6bY2yGX8EJFe0DLrAwZWAg9TBiHv0AQURG3F2iwv1823M0T9DIKIiNd2u8iiDkkz2m
         7kcsMJAQ3M+3TL9edn1BbNY4KrgSKEqVvwtTunz617/zTD4gvpg3ZXAeCcNEO27nWLnd
         H99Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797424267; x=1798029067;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bt9F+HheWaJFr9kYUZONPZ9ECTAnnAlZ0kBnzyD9hmE=;
        b=t/R8nq+n92woSSoEPxW1cql/Eye64mJPt9KEMlJnXp8z9v73zDWDnlHabCiia2GNxC
         JV3I+jA9BsCAAEj/wcVOvLGwElVPN2pBcNpFkLcUnKIQj0mp+BWwnLRFN5GN9pP9PVKA
         EbRXND3AxNRhClWxQz5159PFvw2gC1Va43Kzoy8CWFO8Ia0N4rVfLCPO9ekuWB8u6qX3
         PBpV74FVkMNJdQ8MkQqqp8wPiLcrmN6aWDPjjR71P8Ll4SpiJKQ5NUe0nI1CuilWB8Lw
         /OZW/YAHQaBsSrJyJeulrvU/2Nw0kiGSZa2zQutdPBLpybuLiEQAkmFDlrPT0VpYpxrg
         Y1Rw==
X-Forwarded-Encrypted: i=1; AL+hErE3NQlIkBzH2+d0TCxr74oedY20xMsatpiQY/g3v0Ig8fCj9vL9UbwluWIaKiXIOnSbcf0qw48YqOzo@vger.kernel.org
X-Gm-Message-State: AB4q+uHex5uIFY3P7mw4zG0v4W0zn38wYKi2ptEh2wQyejOasTPS5s/q
	U2Wqe0orRLSvq/aZHdV++MUQGT6WO0+/IHNohyY7beWppOUDKA+M2QVMUDe8fSo0JiP/h5Mi0XG
	kFF5/Iynys8q90KeKERxBtr9ZUzNn0cWXPlSmru5fm7+Fy+c/qx6Ywa2jLzlqjJi/
X-Gm-Gg: AZFdTZcIKin/wYVO3A1Xnj0qLDzDomgEEjdaY1PBPtll05cowMHq4OR/wkPN4LrY+Cs
	D2/y3+TMIpzdLJAMykKQahiJYeNk4zAAsOzHOmyaNVTCa6wFEbgsFdDtHq9M2Oy525ad9QEyUhK
	wTzeObGo0TO1biHSXvl9nV9CxXNYJGmDw9X2CZ0DfjiUEAMOUiJbBi6IukAOHsv0Avc6dTDNg2b
	7PqlAhpQxsT1qzyegPUyZBVT9BioRS/+Yn1UHC4xNC97qIpR7N//gx3tk0zNAbGKGkSRcEqXUD8
	chSRvf4fWtp+82sN+MrWYWeczUjbHkgkqS6AMWu1Dtr/0W3K5XsANlEJQ0HVhrKdK/xn7Twi+wq
	FF7TYJFrrc8iVu9WyWYbHhmxcLrb0gMg/tbHtq9MDQpnPO6cvWqGmZmq5uUIBuDSj3jDR7Q51T2
	NPMnzRUA==
X-Received: by 2002:a05:6808:4e07:b0:55b:f88d:baa5 with SMTP id 5614622812f47-581f1ec4159mr3151996b6e.6.1797424266876;
        Wed, 16 Dec 2026 04:31:06 -0800 (PST)
X-Received: by 2002:a05:6808:4e07:b0:55b:f88d:baa5 with SMTP id 5614622812f47-581f1ec4159mr3151965b6e.6.1797424266334;
        Wed, 16 Dec 2026 04:31:06 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c90202cf7bsm1038755a12.10.2026.12.16.04.31.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:31:04 -0800 (PST)
Message-ID: <c76734a3-0321-45c1-a3a7-b98493604966@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:31:02 +0100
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
Subject: Re: [PATCH v2 5/7] arm64: dts: qcom: ideacentre-mini: Use one 3V3
 rail for both M.2 slots
To: jens.glathe@oldschoolsolutions.biz,
        Bjorn Andersson
 <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Mostafa Saleh <smostafa@google.com>
References: <20261216-x1-ideacentre-mini-prettify-v2-0-83980f537640@oldschoolsolutions.biz>
 <20261216-x1-ideacentre-mini-prettify-v2-5-83980f537640@oldschoolsolutions.biz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-x1-ideacentre-mini-prettify-v2-5-83980f537640@oldschoolsolutions.biz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: n_G2ARuOGEE-TLEKOwxjooc31Yq44_Al
X-Proofpoint-ORIG-GUID: n_G2ARuOGEE-TLEKOwxjooc31Yq44_Al
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX/5fFKmxtiasb
 rMP4vCN1a1y3kgqJAkQ6C4RzACPcDqHdhOKxp3T81NUI5FF4mGIxlW8VR+FJH1RyN6ikj4vaQ29
 N8W4zhD9UF7Jh5kfWl9ayd6EtPDvBo0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX3ch3NvNxwXdi
 JsCzCniyE4/qtG8gVwE/jMNh0jwuhu/cgp/oCxZ0XdG9+bSqfYWS0pBygEFotr7xHzH4/5UlYdt
 5LsG0WydrZe6p58PFsJ9E91jyyDMqjyEIxbE+rBSfKav93AbUczSu1Pkz3EAHJaBGZ1KVPe7p8Q
 Odm5FyR1xZOX7Rm7nj6fo4v4pYARpJf4D4xcj5FXVTHQtJj/UHum7O2QpK+GmHTKvR0N0WPfnvj
 pw0fJhkemRpvnq2YdxTdy8aF9IUeMno7+zq576HnEvmnhhrUDlw5zmVzRPxH5sbCm5wqKrPtieb
 QBJhr9oddyCwx7AxpMJlf51XLroP3gt9i7e9MfR0ymflt0hu3qZPirEA8xN8Ywc4oJlkVkr6OLa
 VIGFlMhH9bpXr+qm+rNvhMWXexfzqRZSJ8r7E0x+MAhmacJGvxjQo1WhCcJy10vPHprhTfScvYR
 Rau7/qCw7Q+nu32Cxww==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b22848b cx=c_pps
 a=7uPEO8VhqeOX8vTJ3z8K6Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=gxl3bz0cAAAA:8 a=wPcAHnI1HSU9uKjIkqUA:9 a=QEXdDO2ut3YA:10
 a=EXS-LbY8YePsIyqnH6vw:22 a=kiRiLd-pWN9FGgpmzFdl:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160049

On 12/16/26 12:23 PM, Jens Glathe via B4 Relay wrote:
> From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
> 
> TLMM 18 switches the 3.3 V rail for both M.2 slots. Driving it low on
> the sibling IdeaPad Slim 3 15Q8X10 (same q8x10 board) makes both NVMe
> drives, in pcie6a and pcie3, stop responding within a second, with
> completion timeouts on both root ports [1].
> 
> Drop vreg_nvme2_3p3, rename vreg_nvme1_3p3 to vreg_nvme_3p3 and use it
> as vddpe-3v3-supply for both pcie6a and pcie3.
> 
> Tested on the Purwa IdeaCentre Mini 01Q8X10 with both M.2 slots
> populated; both links come up Gen4 x4.

More importantly, did you do a negative test? Do both fail if
you toggle the leftover pin?

Konrad
