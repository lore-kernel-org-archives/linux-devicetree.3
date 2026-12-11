Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981468;
	b=AIrW53A0AZ3JI49GqRyDtep9ek8MYAe+rEZM79aUeTLIY8AtzADIV4dXEovi17hRNSN3
	 Vd4hgYNg0cCkHzahCsMgrE4canQt8wvDf/vQxjlCUT9eLpQWdr4fDw9Dt1ODIk6fFM0+G
	 1wCvahIS6CGhD+IMc2wn5kUH2j6Lj4AUVHE7+QG2+eYEzhq+4jVpXSJObjJkJWEROcRIK
	 yV4JixdW4szcpQpM9IGcaB9uKGtkZIvJmWtD+pRppKKNCoqEQK3CwNqelSZkKtIhv4g8X
	 fGV8Qj/PbyzqcIsqR/sNq6OuZuhYZzeUwkM2IZhkS72dFC1CcOUQSLinuxOwhHs4pEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981468;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nYBrHDHUfLMgJHnVIEMqVv5hqNzyGZGGvR6Ygvgwmsw=;
	b=cSWqjQ2j1PhLPWe7wq7x4OMOcIikBZq+2YD/+lQnHvzHdfse9GZrXhMzCNo3JP+fUCfs
	 15o6lTbKySZSl/+lr09R3du+IzpnwBzpX0hgsw0idPChOIc9Gj+1VTsF75D56kl1cexYF
	 ob2CsKE6/TcwUNI/+a83yWsFdBMcEgQt+hhtw8CP8QRRTnIYkg5obhJaxCnqDjEWMUMuJ
	 +TIIBWEs6HDfV13AKNs6m9OE6vu1iXqUU4k3T4C51BCo24L+LvHxEtDAPFwlZDYVkjQ7Y
	 Pifs7tOOEsKVMIkadzs7kMltLeQhDmJfT8tYeNuV0ZvVcj3K2Q7paUKjfxS4LyNotwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PWpJiapE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AwytZZn6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8748F606A331
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 09:31:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8748F606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PWpJiapE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AwytZZn6
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pGN21484056
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 09:31:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nYBrHDHUfLMgJHnVIEMqVv5hqNzyGZGGvR6Ygvgwmsw=; b=PWpJiapEk+CO/qYR
	DE44XTIFb3yNPZRnYwlIrN0+QZEW1lo0YcdhHWlkiQH2p85ZNiiQz2oM6hC/SQp6
	LbrZgcVvjLSq90j9lyS79IHUX3qVwtEx5MwxlNEd2RwjLafT5BAha05eIWAJKVt1
	F+kR4jsB/ngwNcKdBDtJyrGuEoG8YmMO9wOzW0CaRKbFQPTy98Z4uxFj9gzfELPo
	/WnvScveOv2gNJj9KX1DakT4+vP1FtKfhWQW2fz8MmgOHuP+NuDBwBxYWgqWIfxG
	TbJPO5gSRVDCUNlSirVnPC5mnlEg1F1Z+5nGyFEtjOL7SQSRRsXn1s2+h9jiy+64
	w4kYcg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukgne2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 09:31:06 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55cbd8c22b1so1880341cf.1
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 01:31:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796981466; x=1797586266; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nYBrHDHUfLMgJHnVIEMqVv5hqNzyGZGGvR6Ygvgwmsw=;
        b=AwytZZn6sL68DDqXC6SWVLSZ7LfDddZ1Nvrn3ENmz2w+j5KtJ2viaa2QBTAMj6+/X7
         ItdZTKnnaKzCaJsKZQa/vmgHfIgTaVGHn5npS9kQAY5gPqwslB6c54GhFJWAcU8OVxZd
         1Jz6PjzI6jbOBC2xe3JVOFW1uD8/MYm/Mhj0b6/b217XD6RKRvaAWgAVpskA6wwWz5OR
         E/Y3AEW1YhB7pL5HERCMXe71PdSKDYUYBMSbKcd857HLxCwFQWhK3/N80baWOkkUjh9d
         7WE0Qu6Pd8cJDvB5Ahq+BC2atVoJakR/vJPECsqW8W0SiceHGgp1vxS/trnGrSkZ45q6
         y8Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796981466; x=1797586266;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nYBrHDHUfLMgJHnVIEMqVv5hqNzyGZGGvR6Ygvgwmsw=;
        b=WupH5/ATOfeo0aybmknzE06pz69TAMzbkfjpRM9ouJmba1Yr0cNL1v6uotJH/0eJMU
         9w0mL5beHkm7Y9eEyHJvafGm9CNJsjQaxWgo1XUuMNXWVqp8hnWTMDDvMsl3X5bPvPoe
         Vch28KJiV4WwGGuY+B7ZehLa1v7Kgc+kQ8FxuCkTdd+7rTUN4A8is/1xKjvzk98NcTNm
         zyUU4vJ5sDSXUEWxV4cdDt9nYDplZvdtF3yOrYm4PvFRF+8wu9ORpKxwstcXVeg4Kdd5
         PswFWoqO80g1/i3iMMe/YGlULRc/9wVVcTWSEucQfU+tRzXv31Fje0xaFV2vaIh+9Q9u
         B0VA==
X-Forwarded-Encrypted: i=1; AL+hErE6d/MUV5SIY8KP+5tDfK7XIX7xl4SGMpYvhHZTa9mr5EuzJMZRWcWiUWRF93dVa9xGDy+ZK9WtuduT@vger.kernel.org
X-Gm-Message-State: APuU4Z9ekEApRL+JHuaP9q49j25EZSvWAw2g3jGG7hvi7SW+zvDJasSw
	Szh3Hy9C7ovzealoe7SiI+OktRonVIL3YeTxqZlNvBB76DUJgsRnQk2Mlz/TvilTv1WA6rvwVas
	GMMk+D2+OkcDNbXWGywVGCQTXjYDwokct0zh/8TG/MBTm/kacMPbevHnSM4j9Vhdg
X-Gm-Gg: AZFdTZfYPG8Ub6fJevtOBMUekfZnVKpPG0VGeMASubZ55KVcKzSWU4q5HUgMz81wPJe
	0CsZdgVk/DZgT0UVEs6K0CZscOtl94SDEbWyC8OfmNbQyXQRiKdKRpk1gB5gcLd8u9IbWNYC0QS
	8BsoX0vHiAcikU7OM3u25pSN9gtODeqWhUkZPfSisLEK+KAvzrCLoWkxqpw2xITf+CvqCuyirfK
	6hB9rXEh6VMGM35RBnLrq8i1jfjyn4pngcXk5gtfFSN5Yb6aOTMTOJLwpajK9NhV7sUTVh2h6bz
	FSLrQscxykcKTbO6DMsBZn8h9odq8DHhm7r5nyrDAhN+HMa0IK9dXED4CmPcnlK0vfn5sbjaeJY
	geOPOGbhdFYsiNu6QtqWc97gyIckUBw/dklozt1ylkaLtkRH6AYnZxMFttt11feOoAB7MRrM=
X-Received: by 2002:a05:620a:3181:b0:949:7642:6de7 with SMTP id af79cd13be357-94ae6af9b33mr396478585a.2.1796981465759;
        Fri, 11 Dec 2026 01:31:05 -0800 (PST)
X-Received: by 2002:a05:620a:3181:b0:949:7642:6de7 with SMTP id af79cd13be357-94ae6af9b33mr396473085a.2.1796981465155;
        Fri, 11 Dec 2026 01:31:05 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c16046a9d3sm526998a12.15.2026.12.11.01.31.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:31:03 -0800 (PST)
Message-ID: <8b612ccc-f4c1-461c-ab3b-ac24c1d68607@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:31:01 +0100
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
Subject: Re: [PATCH v5 1/2] arm64: dts: qcom: talos: Add graph port
 placeholders for USB Type-C muxing
To: Akash Kumar <akash.kumar@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@linaro.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261126121140.1716190-1-akash.kumar@oss.qualcomm.com>
 <20261126121140.1716190-2-akash.kumar@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126121140.1716190-2-akash.kumar@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: iYlLXt7d2KxQBc4QsvtpvWrS9xOArMro
X-Proofpoint-ORIG-GUID: iYlLXt7d2KxQBc4QsvtpvWrS9xOArMro
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzNyBTYWx0ZWRfXym2XRx85bHdA
 QtCpM+nLFZMc9/BLhQYcS9xpgYjdn99BxUxwM4IYKRw3T3jlyNnn9lJ97b3SIYfKsX8FDzCQRW8
 Z3WhL6tXHBbFYO1tlKMaYL8byqO8l1x7E5NJfjX6FDnMOvTiaR3eiokC0+kivaTwRO8zuEVakU5
 vWkSCYCsUJhWzQ2WFs2bF4NDlZ+ZFrK8yvjicLT1+IYY1tWXJ7U+/j7RhB/z9vlnmnv8gg5UBMC
 4+xZ+8MZ8P/ESWgL2Dp42CI4aiujuIpUGliZEvQLN1rVRdkUVume7B7zYkB1STxUnYmMnpt8k0B
 IzbBa7G+vT+b7RlDE+Dp/Ng+P3zEu1Ufx1/JQkVe9303RhjRqL5/7Rd0PJDUpKOvSRgWN9hPkFv
 HR7yIsQ2hMRmPMFqsHwTEWsxDawiWkooNCBnp7Aj8WErIQ7R4FbnPX376956F4vEztHhNhy/arZ
 HdBEgFiuliQTyiPrr1Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzNyBTYWx0ZWRfX4QXsPVSGYfT/
 tUt7VQs7dUoKqLFLDh+bQIMoZ3Ek+MX7NWpM5NWLBMzxjOMcx3A5XM1s99RPnNwhjRLvdB3i4iI
 F/ZHV4DnlfbH6XTMuWlDwhRfbLk7KHE=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1bc2da cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=ya76iILtSouzqj-4OtwA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110037

On 11/26/26 1:11 PM, Akash Kumar wrote:
> Add empty port/endpoint nodes on the primary USB QMP PHY (usb_qmpphy)
> and the usb_1/usb_2 dwc3 controllers, along with orientation-switch on
> the PHY. These placeholders let board files wire up a USB-C PD
> controller's HS/SS endpoints directly via
> &label { remote-endpoint = <...>; }; instead of redeclaring the
> port/ports structure on the shared nodes.
> 
> Signed-off-by: Akash Kumar <akash.kumar@oss.qualcomm.com>
> ---

Please take a look at the connections in glymur-crd.dtsi - the
respective PHY should be wired up to the USB controller

Konrad
