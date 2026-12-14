Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261943;
	b=ASgMLf58km1OBgAw8wf7Bjvs11o0xqmJaRxMY49c+xYFCGKgMeN5DU9PdCgitGGGBoyc
	 aFRQPYwYAxvyJRmvjCl3xhWsfSXLdJ2Ah3QjT4y5Jij/8VXnOJOt874zPvEHBEmaRMVbp
	 Af17CgMkuHbeFc/8g8F9tFI+gbTn8/PLSTWEIpPwmwG9L2PgNGnJIUxEk/q1roHJEGSCq
	 tKauFO9JxSqNWuong/GSzpUDptdxsBl8VtFCt31DGK5T9aoZ9eZeZhTET9Odg8XzGSSTz
	 LAEuOPEKZGpWkFz2nHPwEHl5aSlwiHWFvxZN8F3bsrNF8cpHr3GY5ROE+A4vcQUr/XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261943;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IFyE7BGHAdlMn9h6CxRhH3YbGdvavVRDiRTLifah60w=;
	b=xDlUMwByZQGkkLjmtl4gHiOrjsc/6lNg4iqi6D3GzIA//88Liva87vkzCTA09RTPvay1
	 hmvahBF77g8ZxAAK0nFkHo8fYMUBvenB4gkVRksG+Gm611q1McOsFdIfA3xHTkcz+VjXh
	 RT+ajVHtY/NK+9w3K+90Lj+gs3tw3ax7UCYFBmJ5/rOJcFTaHqtluilt8ENc6IPc/vM5n
	 NudO7VQ6F3idnRpAAz0Vxg/yo/3F+rDtXp1y06Vo5Qn8ZAEeh+HGj5cfibig+D9HAXLCO
	 wL6UgDnVPibSNdc81acZLIJPnKV6Otp5mm46cEim1gyef2vGRGg6eujnLlXxKEY0lbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=blwevMuK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P1+vJ6Kk;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25653606A329
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:25:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25653606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=blwevMuK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P1+vJ6Kk
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDk23T1530294
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:25:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IFyE7BGHAdlMn9h6CxRhH3YbGdvavVRDiRTLifah60w=; b=blwevMuKnjwDBBPj
	mLBWNgXgUsXuYbmbRGreh0crXYtZc+sRgib1EIDloPo+uC2k06Mrjy9bmz+ny91r
	zSrCoZhkje/qAvoplOssj2uf62xvN7/8zV1TQmX2M9bRKxF3fsT1jn3q8iNo/rN+
	a7Bs2ASpnuRSkMZsHYL/tRQFhXIEPPea8BolYk+UiDsTql4F6zjAe7avpIgnvnCy
	pMmZFv4RIPpXT5uQn6yNd9IN7P1QxMv/zJiJVx78m8PY63BmRQnV0qXmt2wOtqd2
	scoHFIneRxCRZ7wRZt2yleLzFz7n46ZyfRG8JQs8WIva68RMhmmkhenuQI+NoACm
	PF+Cbg==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf9f8yfj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:25:41 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-9a12d30cb65so73340241.3
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 07:25:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797261940; x=1797866740; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IFyE7BGHAdlMn9h6CxRhH3YbGdvavVRDiRTLifah60w=;
        b=P1+vJ6KkfB9lcItRE/t7Xtas4hydTROEHjrIII+bblgQ7Km/sBfr5CLTcxj9m0k4jJ
         vSoDmgJ6JESTXXByYnihguZTv/ta1WvaK7ixVwtY3iQx1L0ljIfcQpQGqUznwC0KSCpX
         TRE6WO7xOnLm8gd+rIEVE1A3h4Tw+jtVkm9MJD9LuHXzKh6DBdhoqhlCjrR2yIhVGZ7K
         GcuAuJ+9HVhaMEVoe0xf7IV99wO9Cb6UQG68e2IbTFh8PZSXEG6iNf9Zc3r7I+ZfI5kT
         3cXKXgN0akAJZPcPipucNQsdWy+PBchEbwSSl0b7LscTKMyiEmVWGe+NWIcOhAXkVPDP
         RAIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261940; x=1797866740;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IFyE7BGHAdlMn9h6CxRhH3YbGdvavVRDiRTLifah60w=;
        b=oJRpnvC5b0rRabM93lEdtexG/j0vsGelq/vpZG+27tendlhIDq+D1BMM0YR3Me5Lr5
         cKytZTgbY0byglucCPOaeIk+WRC899Dof5c0zjJrPc0lkC+2tho/GJi1i54P+gOWNKqY
         bAiRFPohTwbW2qDesij1hv1z7YH+yKXHJXsxR8m5m2smDyRs2wbkm1x2BtdUCkSQ1Kcp
         iaDJj2YYdgs43UGH142SglknAerIuWDYDoRF8/p2bBOkN3aRj/fAG+r5k9AjRCUsbliY
         ZKQicCvoovL4TkIhIr9AKp/a4tBWvcfoZ47lPUrF2656f2C0T1RsfjmOFZv65IVJbYUB
         EDnA==
X-Forwarded-Encrypted: i=1; AL+hErEKpOpxb/gBrKTG2yagSNVR9wu5tBX4vx+ozJVACeM0sypLsnDFSRXeM0qHlSfONGpCHjtwS10ZWWsX@vger.kernel.org
X-Gm-Message-State: AB4q+uERe8EaSigip+x22PjN5BDixIZu7xbds0q+tEQU/bq79N6SETwG
	jGEaFmqwEqHlGLHW2Ttu9eVorwz2n9oObPP2MY7u24wagQUfD+Yz1HzX15ClYDTTNIE0Bwpf6IH
	KCk939PCCU4EsoBpzaI01S1AhgZSYPBf03wzgXC2Q2sK8UThVghGmZEDkRCT1t+L4
X-Gm-Gg: AZFdTZdC8MP6FgL7lHGp9GD2SteE+BmW4uE8fSmWwmyucc4GVGQ9QM/mOBu64nANtwE
	iED0HANSZGIcz6AhRSjPcSF0kIaLYJCQ/9AWwwssX56TDmA5yrcbc6nVcI92Zqz8CrJfHONOhho
	kgdnc/nokP9n/rZC/D9Z0BbgVK3ypyLvs6zEp8KRVI9/lpM47MWNBqPeeJ+fm1mDpbHwHnZ+4Mm
	R4YzbPunPWGukOV6rvo430IZTsDK4x/27v3fWHSUkHCUwHPKkBoKPJjXFcMrksP6ljQD7/4hKz1
	TIeENEetRE/yR1tTaexmcZtJ/Iw9MhuLOCC+fkd6Zakyf3AwrhR7tIbKzRw5PUFY/IpYTg7kE2r
	zzjz/JjZ3JoOlDL27CpwT+JIYQFh3kcaxfSKh1cxVXj8JOy2X5TkalAMQhrKZi27U3x+d1NQ=
X-Received: by 2002:a67:f0cb:0:b0:7db:13e5:bac5 with SMTP id ada2fe7eead31-7db874cceebmr3352045137.3.1797261940426;
        Mon, 14 Dec 2026 07:25:40 -0800 (PST)
X-Received: by 2002:a67:f0cb:0:b0:7db:13e5:bac5 with SMTP id ada2fe7eead31-7db874cceebmr3352015137.3.1797261939921;
        Mon, 14 Dec 2026 07:25:39 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c5c026d322sm1242231a12.15.2026.12.14.07.25.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 07:25:39 -0800 (PST)
Message-ID: <5df68925-04b6-4559-9026-d796b59fd45a@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:25:37 +0100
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
Subject: Re: [PATCH 1/4] arm64: dts: qcom: ipq9650: fix the TCSR mutex address
 range
To: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261120-ipq9650_various_devices-v1-0-14f53b84c42c@oss.qualcomm.com>
 <20261120-ipq9650_various_devices-v1-1-14f53b84c42c@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-ipq9650_various_devices-v1-1-14f53b84c42c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MSBTYWx0ZWRfX2+vQoAkmaFyT
 +1mkg8cDaimGz3Io89Rz3JMYeXLH7RQXnj8WbORokpR5kx7iUW1adgAXfooXv2x+prTsVm4YvZ2
 iJY/UAlc48OiywUp/KmoDn7JTujn3NpfTPNxnY5t3moYkvjBE7BE+QDbwZZqLdMO841PAod74Zy
 1Zl/+UVfgqtqiZ4jfDFDTbDX60k12aTfbmsBp01yCeZ2rf3qXEr/jI2CdioTb5KLMo5yzBeo2Xf
 KehoBrpQ7e9Jq6sIYM4fnSVkvy93UqDrAKCL5Qv6UioAawZcxdLYfDlQfGDJvzSOyD2qI5CFOgc
 5pn0vzS/n4l+bS/AusVUnphNDyd44k4GedhjmaeJ2VmcV8bLa0jKnRujDH5biMq4Ees6zVPUgoj
 +GoqUvkhthW6hesWDF4Zvpwfgh+bT5N3aMKHlIWeMhLB+7Ykll2P/2HAdUuMM8iot0T1zNp5ufP
 Gp4bjnftzd5loBhEBZw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MSBTYWx0ZWRfXzNsl5bN0zCjh
 RrokMSW+HUdOqarMDgHuk0lbi2Gom2IaKEMj3JH0ff6eqBLnjEI+FaTjuq3bm9MSSwhc0kteBj2
 J7O+jb3XWrRFGyOWfjecptPMR2SLuzY=
X-Proofpoint-ORIG-GUID: D1Me1KmOLsLtCrCBDxo4KRpTEvuge17L
X-Authority-Analysis: v=2.4 cv=Ds7Da2/+ c=1 sm=1 tr=0 ts=6b200a75 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=iO7Z9d539XdOpRfm4J0A:9 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-GUID: D1Me1KmOLsLtCrCBDxo4KRpTEvuge17L
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 bulkscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140061

On 11/20/26 9:59 AM, Kathiravan Thirumoorthy wrote:
> TCSR mutex region is 0x20000 but it is mistakenly mentioned as 0x57000.
> Fix the same.
> 
> Cc: stable@vger.kernel.org
> Fixes: 8cef25a0044d ("arm64: dts: qcom: add IPQ9650 SoC and rdp488 board support")
> Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
