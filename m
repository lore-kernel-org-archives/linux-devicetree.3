Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810424;
	b=s2Oz2dKflbsuODLzK5Va3DiLCaC6HNEtf7yXpDyeqiKkux7zPxYPKd/ZRsWmHHNjZdJi
	 rEYHFOd18NycSomgeXwTEcIv5oK3Qy5MATIt70JAP8Yp5APTfirBTGj06p8AHYH1BwFMI
	 KZsvmK3GK8FzNe9CmjmCfGUCUrEnIibYVL+AMrG+UHCN9f4hXrrnXWVg62H2hhPGitCbW
	 dNcDq+IFmJIhWW8+y+yJqcTHRH1uZ0nzfFb693dzIFZxhuAcnEF+LTqn8GREZcZ6owmlu
	 OIurpK49s6Z5ocAWNyfGnNJovTqzFPmscedpTlGWLjAT1O2c83T3l0Cvpuqd1sIDOBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810424;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Po0dHKMiCXch/axK2nzP4icS5TqJd6ydB37ln6h+6Rc=;
	b=tulUngWhDC7E9mkFN2jRQq/82givxAJmY+vN2sK1f8a7iOWnGy4Af+6UBDUI01Yf1owJ
	 i56OSuuU7bk5HLWHUAx+98Qc7fu5o7NYjL4tbR+RJ2SqYb2hrtccCljO4rarpXLeZ/m6i
	 o6JTu8uhf/wfFcnugCzkVVqkOOsd9UA/8L/9AnfiiLIVbQKjHqTWhGqNibYjRmzKhAxGj
	 YSM3LbZ7YblTZ+0MzsSqK/qdZgKZDrElj6TFqauFf82cw5IYiiudlGe1KZTM/grMb1oQp
	 8cyPWRL/hZiyTJ9iMZqAkb99kQX6+NM2PxTy63IpVfYwDiM5vj+sF6y3qVtQgNFb8xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mrnFtlId;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q+aIH+u8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83A72606A68C
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 10:00:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83A72606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mrnFtlId;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q+aIH+u8
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97asUQ2697866
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 10:00:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Po0dHKMiCXch/axK2nzP4icS5TqJd6ydB37ln6h+6Rc=; b=mrnFtlIdm7piCIKt
	JldaheQNXHWpoY5EEeoW52CgxM+EGhNJzJpoKvSlq7Jb9wMOuNJ5YVjQ4sG1Likt
	BAXRLvPJbJXxTmm0CGgwCZkJg8Ocoeax3wCTW3DWiMcN8Ky5kvtbnZj9yJPJeAcD
	kH9UlIZTdEz/YQmSaYZj6nBxN743cw+tN1V0oaLSHkiWryICB0wT8vXfz2/oDbEC
	CvyqfZn9lhPQTi8HMRZnhkUnsZ4V8Pf3bcCShJhv03/JqcuLU5xJQuhtUw2xaCcc
	LVMu1fgpX4ef2R4+axcvpIG8kEeQCIFGS05DqWaLK823sm0nDDKY9BEQ+mCFKHmv
	4MYVmQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173rw3v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 10:00:22 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55c4997063aso1742531cf.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 02:00:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796810422; x=1797415222; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Po0dHKMiCXch/axK2nzP4icS5TqJd6ydB37ln6h+6Rc=;
        b=Q+aIH+u8gdLBu+cCXGf6KrrkofQfpb9FSwSS8HwYFcA0tl5kmSiyhkdZuCawX6DyjY
         nRSQfuX6GB65Fkrtjm3gFM/xv7qsimo728M518C2ZnXgRQs8qB0+S2lrgm3kgTlk8Rg7
         XPBDnD0uM+RAw4Pwnb8R4lPwCjoSULo8SEa2Lvs6v1sgWv5B1J0dHxCdYA16TIzC0CSD
         Mljn1aSSH1n0ex1IcIPMdIlFiRN0S9cJh4UjLH8wM5wwk1nMxHJeivXtr2AeiQRP5Y1j
         jjcYRcE9NAqnTFn7P80UOWhixVzzc8Kn7bRrs5JEnzmlDgIKhB8TQ2RH5414LAZ8HrVW
         rJBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810422; x=1797415222;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Po0dHKMiCXch/axK2nzP4icS5TqJd6ydB37ln6h+6Rc=;
        b=oUb/Udb0bh797W8dhe46QJOCMuqYuoasUXsGqzvpphrsRBHOPUOx5NJ40TMUhUC/+H
         tpxx0B+GJH8eBQLTHyVuMR5doaciwFCxR6RbQd2pASNFgLUfPKDTBB+KZlmzzbEOStB/
         RujcY+VNPWX/AyXoui+PRunnfdE4NLvcYorqwlJYv5BQsu8mQoaBNYdorksqF+cZVYWV
         rM85CdfN78nsqIksdVnR+HcBrOSUictets0gkT9f4mp/GtbwB+EskvrSaaudR0l/K8xW
         ru0wBmB1F4cipKuHg664uCRtnF5CPuWsA3C6Ii6oTVpO21Jr4e8Cks3bFgPcBbkVn8dK
         /04w==
X-Forwarded-Encrypted: i=1; AL+hErFJ3ToQCMRJozhOJrhdBPhJj7K+V5y+MRxfgE8iYSSm+c6XpT54/TI2LPA696h//JfRGUTfuR5YJcHU@vger.kernel.org
X-Gm-Message-State: APuU4Z+aK74fASfdQW3gOq80JmHT/0N0KAozpFeYwYLuRELv7tBIXEFQ
	qhLiyXMLG49xbTkzxq9aakC0Hd0s9C2gxGIqOUh1T5VDnko+K9lJYxKKToDZK4HIYm/080v7vH1
	eyX2qb03Kgf2G+E98qrlISiK1G6AEV/A/Ar6aX+cQdSWikUBZ9SZRCS/gi0zyHl92
X-Gm-Gg: AZFdTZdj2fV3k1Jb5ZW9EOysfM/aJIfQ0cMzgVm40kCLhcknCdSUi1TsZEPixmeVCfp
	zCzVo9w69IE1/o8CPBB9ncIW1Lvmo6lPSk6YtuAbbPCjOetMn3xofkyJ/bCN/OkDcp8m13cMAQw
	adIHx+Di2ovthe6ezAouE+70qCDpFFrLnyy5Yu485n44F74CnZTRnCPFAb8xw0+vg4sTAVrhzwu
	EhSJtCDyfLlvIrxII/jMcwAg/6ZxWUawjAvID5U7WlHDILBC4Xq9Of0lHZtKaDxGgzymhFOIt7g
	GHZhl4rjaM3fCQ3F5P2E0V0VhMarnuFUBwT//+RIL1uS8N0jpZD+9WS7zCHPbqH3hwXdEk8/Dn+
	7znrECqR3T4Nb/clnld87hApSJdCljbxdo4CA3BhQ8AyTDU8P169FtHONk33gkttcBDKi2w==
X-Received: by 2002:a05:622a:a8c8:20b0:54d:abe1:b2bb with SMTP id d75a77b69052e-55e852c52e0mr7770351cf.4.1796810421120;
        Wed, 09 Dec 2026 02:00:21 -0800 (PST)
X-Received: by 2002:a05:622a:a8c8:20b0:54d:abe1:b2bb with SMTP id d75a77b69052e-55e852c52e0mr7769681cf.4.1796810420494;
        Wed, 09 Dec 2026 02:00:20 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c51eb9sm63569266b.62.2026.12.09.02.00.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:00:19 -0800 (PST)
Message-ID: <0e5ef301-7c29-410f-a95d-aeb6c03f6ea4@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 11:00:17 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: glymur-crd: Use pcie-m2-e-connector for
 Wi-Fi/BT
To: Zijun Hu <zijun.hu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Zijun Hu <zijun_hu@icloud.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261208-gly_cnss_dt-v1-1-c14a52af0a81@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-gly_cnss_dt-v1-1-c14a52af0a81@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: vzqwEWBNbQ87ieVWqiceGERQZvyZZMyt
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b1926b6 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=wQ3EpnGsijWOTtBlUYIA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNiBTYWx0ZWRfX8IZhu9+3uZzI
 /3Y2n3SC24IVbYSShu/jwvdI+bVyIB9vqI9RIKUfKFc6A9iOUKIBqTdO6ZjKCEdwmcG8xlVrRhd
 3i9118qQp5ChOEduqLGZtTWXeDaoafQ=
X-Proofpoint-ORIG-GUID: vzqwEWBNbQ87ieVWqiceGERQZvyZZMyt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNiBTYWx0ZWRfXwPpP4h26COB2
 +DN3X020oiCSFkQVj1XQQcnUTgQzyJV1VL8gLhSReY9FY5g6nEjIsZzypEvV0p3xKGi1u+7C1TK
 NNlC1I+c9NmSuKucWNsL/gF+BZqhAL3VM9XYhG1C9PHsGb9eXF99xoKEIIJ3E8EeXKcQMIWGTX6
 hv8ekrCr4uoeN0jbBqcj8n2NTv0I9mKM0ofQyEWV4cGFBrRRLQkweLWy8aD7pHI6Sf9dfoLj+o8
 Tz8BfR1SBoMAyOZzlyeFZCPHA06g+s8uofJn5F/REHUjtvqULwmnkSHmS/5xS6z17g4SUIH25xq
 tf7KmkvlcSWe+bc30zWJyLapXHDHgPSiJulJI7esbbf5D62jKA7PgLAIwZy0aAKshNQnXHsbTsw
 Ff/WKl1qYO8000UlFfKbxAJkuiVOwNjbFUXvsBgWknAmerBhu005rQkmiW2tWFGRQiiLToKtXdA
 9K6WS6zIIJ2sW7f0EkQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090036

On 12/8/26 11:01 AM, Zijun Hu wrote:
> Glymur CRD attaches Wi-Fi/BT via an M.2 Key E slot. Change the DT from
> the fixed "qcom,wcn7850-pmu" to "pcie-m2-e-connector" to match the board
> topology.
> 
> Assisted-by: Claude:claude-sonnet-5-5

This tag is deprecated, checkpatch should have pointed that out

Konrad
