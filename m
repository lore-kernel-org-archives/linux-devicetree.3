Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986844;
	b=k/ZJEfyoLGeDkpg3aWKUHgtErJ6YiMesrOLdKki0Q6Sl0+bzHh8aPZIQ4tAegSJC4KeT
	 cmsiUnlkw7D3d2R/yqi8fc3MKS8I/gAjyP1nX2j5lmJCrTMHeTJOzrHZFIUVt7pgZDp9U
	 ccaHN0O6mpIAqhZnALB6lw8vQ41VQlcQG4lkr3UXLstPydFquEkGQa/EOizPG3Nb+L4te
	 lIDsX3t2ma+6YCTR7tpbSnJONQN56GbKHTmTXIn+s/CbqHiZFhisP26pLTBHFFZLZPeXD
	 XyepKTElAybs5z1Ho5l6L5stwSsK2zy8pPtlzHwGnQQY3jgA9s9Knn72OH60GbFH0JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986844;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=usp7v9xv+NMO8oGHENcNAtRSjCknb+hYB69ifF15l2w=;
	b=frcw6ei3O4eG9MZiRPzzWNq074M07oIwq444MGfcoHjGB3JDmS1wDdDnjG12yPfeJfOL
	 yXIVQafz0bpirhPXrFz602BJ+bwrC9J5XeMzYaWnai09exXp9x77O04y/npQp/rVMMSSw
	 HUL8vM+e/uax8siDcHOG1gxnMEgZQE/fhHRuTGe1uMbJ/xcqvkGuATRMGiBemfzg0coAb
	 gmtklmesEDUx4VqAMwvkqSH7FBSboB2QiwUhFuayid9VEZRzvtbanfQGzksoKYq8LRQJP
	 CK6IEk2Uz7zHRonSakrrfae6lTGLOEEv6hbGdM39wkb3jfAWZCiRh1Wth6YYyv2ybZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oU1ygjuY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MZmXST8S;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36B43606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 11:00:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36B43606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oU1ygjuY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MZmXST8S
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p3co130675
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 11:00:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	usp7v9xv+NMO8oGHENcNAtRSjCknb+hYB69ifF15l2w=; b=oU1ygjuYHCuNO2yp
	ACMrZAAWpSObetYzcWrpRvNtVBt0Ektoo314IIEIRiTx0RVtFodnUkD9ltXhFZlj
	rxfctHie8T7VGL05eXHbIKAfD9zE4nabLLILcW46EaJ7sXiQOtWppy+llOWyTgLN
	ppwIM9tMl01ZdhtUhUbkIaOINOOIMmkaeoGDmpVHyHf9WHS3B2Z8/k3W74cuqdw/
	7Hk0WYwu4GavT19H6JWyQsVAyH6GyMRC248ZKQpSRYomjJ6G2WL2Qx8TDhw3OB9o
	5KWrIUY7o7GLFUr3XF/bU1EE4EtzuhjWLnGDNZTJF394gmHlTBC1jOqUy7IbvRs/
	6STB/g==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8h05j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 11:00:43 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55dc6fc65ebso1301651cf.3
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 03:00:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986842; x=1797591642; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=usp7v9xv+NMO8oGHENcNAtRSjCknb+hYB69ifF15l2w=;
        b=MZmXST8SnLTu4yavaamHpJ/iobfiCntoA/WqLKH3xSGoiVYY1qQN8IVhDKss7iuroi
         P2sN/rWoqTjkTmchQA0h87APmcgmeSvgua/vGPoGzYqbFj1rBfPn0eLibqew/rGtrR5b
         5pPF5RaV8V0lPB94OJOmXy1rL7empuLkIepxJZO4Gc++pGEXtt5h1px8BJdKbLkte3cN
         KhggHW1/PWKkqBjLKVmRdd1GJsMuxwCjwjJT3DtyCsGXDF/qnQDoFQD7+7YHLkaBLE2L
         HPYnOwxkOU3Il0yIZY1T6pEj42lntSi21ZdiXJY6YVD+2LU7h8ROPI4pelceX4+zgXpc
         Mznw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986842; x=1797591642;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=usp7v9xv+NMO8oGHENcNAtRSjCknb+hYB69ifF15l2w=;
        b=qe4kVLIs7C3hopsJmxdGm7A7DsdVSrxymjX2yWSUlXNrktjq0aM8WMzNlBtihu4T+V
         dPZ8U90p0BFIbUkFhuLqG/kztpSoCFaLepkjJLYB4zqsJtBWQjLhYcVoy1xyrBwghK9m
         06vkSNN7jg/Ky3tE3PzD9zh8GLHzYwUfM0dPSvluHL4RlrMtb6rWHaZ4HiRsD8lwO+ZE
         Jv5/qplxYsxkx7yYEiySs+T11czps7hcwqBl5+ktXbVLBNTzYEvADZkZEMbXKgy6uxsw
         KNnW/cUw7K+fr4vJKMP0Zi7pAYAAbahC3qJsd7mEDu3V+fERkb/wsm9LDdLDEh2mgQ80
         t+Hg==
X-Forwarded-Encrypted: i=1; AL+hErG4jmRDzj4PGjjyDF9p/4d0SJ0AIO/d742fZueSvzCPqcMgznoZSvlvs/IWhX/ExDAScdI0FOJPsC52@vger.kernel.org
X-Gm-Message-State: APuU4Z/GR6WgvJXIoygEFOS4ilESQMR4rh/GaVfOjRenognq/QM80tFB
	vZz6QCTycm+90NySJ1FXLLsERK0lZ/Nez4RS2c4JfE2HVZQ/em3pZa0zECRwz+KX7kKfLOHnLDZ
	fy+0p3+fBvUkrXOrDXiaZjKgXfIy7L/yFb/XxYpeFvYbtxq2GpNxsNH2XBA6zXfHj
X-Gm-Gg: AZFdTZfJD2jHL/aDMZ8NZga7qRZ5iylZ43htv0bjRD9+whIcCNdSLu4lDeBTVITHeVH
	fKyWNYJ2xZ9LxMFYNZoU9ds6mrMORGNIificPn1pq+U8pBKPBLHQTguCQeqPW1JrrIewAl0MHws
	jprBe+exmZpgJ/upAXgrBMLAhoqhFz0ShA8YedB1DQTnDxWpJjoV8pezP+fJxfnxjLY1oH5P4ew
	/XxLClpInhfr69eddLsUjDHsBc5Xg9dE/MR/rdgWmEmVLfeYBcAbo5eRkdVDCoBM297tXwQYDRW
	h3hv6B7oh9f4G3jWUCAQ/WqrYGLzr2lQOrDm7TCoWkG/BVLdMAq91IV89TslesxtA58k+B057gB
	A5qusKO0K2cHZAK5jsL9ebsZimbxFnJVKxnDD0nVQIgOXd+KLgE09/qduXN3hFLeuyCHj6SY=
X-Received: by 2002:ac8:5157:0:b0:54d:abe1:b2bb with SMTP id d75a77b69052e-55e9921e7fdmr38498661cf.4.1796986838943;
        Fri, 11 Dec 2026 03:00:38 -0800 (PST)
X-Received: by 2002:ac8:5157:0:b0:54d:abe1:b2bb with SMTP id d75a77b69052e-55e9921e7fdmr38495981cf.4.1796986836435;
        Fri, 11 Dec 2026 03:00:36 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d095085fsm68332466b.23.2026.12.11.03.00.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:00:35 -0800 (PST)
Message-ID: <834e2091-2e06-4ffa-8b52-7d9b06f00e88@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:00:32 +0100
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
Subject: Re: [PATCH 5/5] arm64: dts: qcom: sm8550-xiaomi-ishtar: Rename the
 VPH_PWR regulator node
To: zhongyuan026@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261209-upstream-ishtar-dts-fixes-v1-0-361388b8e19c@gmail.com>
 <20261209-upstream-ishtar-dts-fixes-v1-5-361388b8e19c@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-upstream-ishtar-dts-fixes-v1-5-361388b8e19c@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfXwmvNudiSxt0z
 5WtAP33dLDZVqufbFjGPoFCsGeumCB2l5ud4j6ufxKzUTkXFBAZIHx4dfmGXFabEyUfZpZjFpfH
 hrTuqrZHLgnHj6yMTmRUD4snWWgXnahAOZBHSWjdTyS1LkW7qX5UTwm+ObCDJsRuTXpe2MOFfJ0
 Ok/NEFSvWNO3uj2D9AcxLD9YHGHSZrC4QA0Gz+h3bMxV3YOyKeubYmfdTT7NUHXAuvXmDXJTLbT
 kYV1fmfNOJ0/F5ApQBbQJuRkep/Y7OWV4fliIeYo/qNuu+dme+cDZSAVzVEc4VD83aZcoOsn1P1
 xZtc4oGAlR1tL37VQ+MKOwiaA3Ipo2xI27y+ymVzbIleTXKoK8XzXP2ub7PfRqqeI32cunzNcXH
 zmmUBoYFtnibG+kWdwSSHr0tNXxl6cUe1DqNX0ees4RKXsGNVQv48RT6ZIf1KZ+Qw9KFQXgK8LX
 hByatq9AaOcItnFiErw==
X-Proofpoint-ORIG-GUID: HkormRKSftuxin1ZAJ5buj5X_46Pol89
X-Proofpoint-GUID: HkormRKSftuxin1ZAJ5buj5X_46Pol89
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1bd7db cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=pGLkceISAAAA:8 a=Nt1mlb-hO7KH4zEZgDYA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfXzMzYRjDaGH/T
 w/GoPQCairPRMgOxebqhba+L9lCoTCQ0T5OnwjqMGojjPZZRBLelnlfFFI0zLFrgeZ8pJ8b/Cd7
 r7deQa9fLuKioqmtaGVCbINrm14SwJc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110043

On 12/9/26 7:15 PM, Zhongyuan Zhang via B4 Relay wrote:
> From: Zhongyuan Zhang <zhongyuan026@gmail.com>
> 
> Fixed regulator nodes are named regulator-*: rename vph-pwr-regulator
> and move it into place. Also drop a comment that asks for the splash
> memory region to be named "splash_region", which its node name is not
> and does not need to be.

The "also" suggests it's not right to couple these..

Konrad
