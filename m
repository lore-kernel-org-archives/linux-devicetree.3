Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829069;
	b=D9LXbqs75meddClmNW/5fGV4VwWu296XmKGc0SDW3pE/z3Rdy4ewjMarxvQsiu8EJf16
	 dzVvSX0vJ6wd8FIqoP7YPVCK3Ta5FizWdrYf9iE6tkJZ3pn4df3IL+YLUnTTHJV37Y2tc
	 eje0HiT93DRwQQmmPYaUvQ4e/ZLePjvyVyEsIHETZSOeD8Lcdp0kNyxdnLoLavXnRFnpZ
	 ISFW5niU/AJxlYtbqFe72AjhwKtuPOO0AmtlyZd+v+DmOEnQ1YXhvtTNUTpnqB0cshkxL
	 6l+zabOsc++97/Id7XdnQud8N++rp1Z0fkq9EI+lRS+6NNTM0lbp0AXjwRvu32HvBeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829069;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YyA0GHGstf4BdZ9v7CX8uRq1j17QjN6XPM/nc9DPeiE=;
	b=c4adtBbHMlQA6n0PBWRkFfIGik/BEXvHqcwHJYO/qDW8WaOJq6d+V4T9HKMtIUrOUEzu
	 +YACOs+nK+jfjoeK9GN6iTx2mUnfSeEs52aQPuHQPpzcdxN5NYsk8ydr2+ABSx3swUrHA
	 fEq20mV/Gk9D6G2+A48jpXTe/rwUq5E6VtVOx4j09xOVgUXDFwn2ii4uaoURt13XQjNMH
	 3i7uQvNYwXVyVv4Mp/xu4AQKt+AbR20rN4ynMMAKkD1lcQfHI9g7DBOySmCxJb/iBROj5
	 dXcdIYHXcaPkqtnc8uIr6MhxcK0GUBd9Z7vkE71bxHEuuO//cGzKR4T7KDbZY8sSv5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="F+p/YHdG";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GcOZ+VWL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1B8A606A333
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 04:57:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1B8A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F+p/YHdG;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GcOZ+VWL
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4agD73351336
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 04:57:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YyA0GHGstf4BdZ9v7CX8uRq1j17QjN6XPM/nc9DPeiE=; b=F+p/YHdGuiZFyas8
	w4HgpLmJLjJYH8utAS8fUjQ1qTrTNHQLkRYACBx9rKN2g8pkxRqjCmvaQo4xnsNH
	aWD4zdkrI3E3+bUcss5tnH5BzPim9gPna5NeF2hTwjrMCRvHj4uxCJ8uK6kizOhY
	SaM4aWjAMIeGASlgZptJ8BdgtNUxq9JXQwrrzNrPY9cnlq6lXT4gMrFDMI9V/hrt
	zZ4VXrIKN8EOS+BHzsId2iMbQtxkywO4ejdnu+oaS6NCpadMQ/PQn9UM0wOkiI5n
	36sr2k2INpDYoJL/uJsr+focLe7IAfyQrZSehGeO58YUmRe2d6smtIRnF7eNF5Oc
	x5po4A==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj0umq18-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 04:57:47 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b92ffca1d0so3330506a91.1
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 20:57:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797829067; x=1798433867; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YyA0GHGstf4BdZ9v7CX8uRq1j17QjN6XPM/nc9DPeiE=;
        b=GcOZ+VWL4b/xieFd/ekZFC99r2HB500ILNnNWHy8E5VcxHk4aGVVgUa7CngHTC34ut
         bXZoZg9lZPT1gS1tDyuFhEGB6JemxaKgW7IQQnFhKoRwDD51i7WjezdG0VpL89XMv9c+
         Vb1hLdM9+hpEbhTZkDkUdTLoJdtRv+UttBjx+acw4LlgfNCxUpL49E1kd8IYy5zxcnEF
         CT5C3M5/nVMVEMwS3IE6AL3CLVfPdYIxmzdARG6QgGiZCDtfKfCr/JtcVKCW+js0X0oS
         E+/9+tU0EYLT7CWF87hUrfFHtXjpAeSRYgk047hPY4ZoZEZGfit7EYEEABYzu2RKo1BF
         aUzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797829067; x=1798433867;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YyA0GHGstf4BdZ9v7CX8uRq1j17QjN6XPM/nc9DPeiE=;
        b=B2s7RidhozGEhTSE26kLMgTYnvUkYCshjOXyhwbHr851gsyunVqSGScuQucmejnbp1
         WRi5+VF/U3UIU23Bd4hu+hpi1HtwuYNp2Q2afjC268FM+gp7zQHahCnMuJGttwqbAc7w
         FjQm8rtAvxy8EyPgVT83AcoQ6eo4NYkElHsrJCepqtcRSxGRZv0czO5Wx0i4zSJq9V9m
         9pRZmNDs5msDXABAZ+GqH4JNe2vodppKiqTBdnSMIcchn3RXkd5VXc3x352ks641BBRc
         XyrU5X9fWRDqe3OY7vtUhffBnpxuOf7a2HTN8f181rblNw4zh8DkeQz7neqsHLRMMwos
         Jb5g==
X-Forwarded-Encrypted: i=1; AL+hErFpPw6a3WF9vpHdqxbcddXd0FurScGMrkDpAI8ruqmvZm8fx3juI9gxuuCKo1BYaTEp342j58X5YzCY@vger.kernel.org
X-Gm-Message-State: AB4q+uEfbUIYHbJFyqMESAh5/Omh+jlnJE+ttS4/tLf148fwNUDhc1cB
	D8T6V2/pYmgA1WL2HmoAQbMiSFDQytGDAroWNP6wXu/4Zx00/DWLEejxpQtm+hZ+oDwOqaUOM+6
	qY+GUlWIRSvKJLYU0AhTsoCPrXc5tMGghN1ZmBwpnEvuUL2lm1f1R9SfkZmrLTRnu
X-Gm-Gg: AZFdTZdTHlpjmiNB9ZW6sSQhusLR71XLXQkFxspKv1zTtS9QN15Lb/yiLiYgIbKmHfj
	3HMFUffkIfAmxeNM15c/qiOj1HVjxdR3UmdT4DsCr+O+Qc/oeeybXgnVLNdzUJfwI6lZlBVJ9YN
	e7dM99zvmgV1rMn0+heEAaMbpbEEjsqhe8ZhOzDdOUIS1os+J9V5nMPFBcK/J9UdVb39yJFYzQy
	wSaVHxwrsLzPItwAM80tQBTMQCaPc+mwWxK1R9e7NOF9+Niboh4f5wADc2iTbl3d7iHyPovAFMF
	U22tIRaSFoNZru3vAU3lDUP+B/hAMGxC9L/iWinqkees2by+zwrrlHyUhpiHCpjWU7CnMrNW71O
	So61U3MGM2UjStWbXzKYnlBYovNuVh7AouJnDbnoVw6tPwmj5oANlCyH/7veajgSv+0bM+47w/e
	dC03NHMzYr0oX+Hy9ksmxQv+MPkEAAurfIfFlxpLEe/6dJBcl9
X-Received: by 2002:a17:90a:716:b0:3b9:c48b:953a with SMTP id 98e67ed59e1d1-3b9c48ba080mr2919567a91.32.1797829066834;
        Sun, 20 Dec 2026 20:57:46 -0800 (PST)
X-Received: by 2002:a17:90a:716:b0:3b9:c48b:953a with SMTP id 98e67ed59e1d1-3b9c48ba080mr2919518a91.32.1797829064831;
        Sun, 20 Dec 2026 20:57:44 -0800 (PST)
Received: from [10.133.33.172] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9893a2793sm9371820a91.1.2026.12.20.20.57.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 20:57:44 -0800 (PST)
Message-ID: <182f2186-36e9-4718-8f52-5f8528298f32@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 12:57:39 +0800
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
Subject: Re: [PATCH net-next v2 0/2] net: mdio: Add AHB MDIO support for
 IPQ5210 SoC
To: Jakub Kicinski <kuba@kernel.org>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King
 <linux@armlinux.org.uk>,
        Philipp Zabel <p.zabel@pengutronix.de>, linux-arm-msm@vger.kernel.org,
        netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, lei.wei@oss.qualcomm.com,
        quic_kkumarcs@quicinc.com, quic_linchen@quicinc.com
References: <20261215-qcom_ipq5210_ahb_mdio-v2-0-3f94c718e1d1@oss.qualcomm.com>
 <20261219142621.37f6c251@kernel.org>
Content-Language: en-US
From: Jie Luo <jie.luo@oss.qualcomm.com>
In-Reply-To: <20261219142621.37f6c251@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxMyBTYWx0ZWRfXzd98meCb82bi
 xnWr8Er+g2vTqBk4KAgIn/1GpxdinhKAMbisCRlY+vxb3NeLAlsFagjw97pHlawNmQdN4jWJw4W
 p++OcPdmcoL4ucCiuc5UWBejVkUwka1LsL6WbOZWZfsSd+peVeKVEFkjqXkhRAxTXwkpQcqt2m0
 jae37grHIkEnb74zarv9+J9znmLWc5fPQvniUKS0ogmRx1XdRix1fBjmZpAYUrZRUgkBB5Qx6kC
 r5XLNI/7ChKWw1agNeFrvuX+4U5U9fgEypEMI5qUcI5nbqnyTDoqwKXz6STbD68ynM4ipBFSOCH
 hXaao+Mk2jKmirzfKTRT0E/vLeBJsIj5NorA2nu71nyeege5qQrtm55BBAw3byufjxOTTp9PA45
 sDJ50hfTAnNEJ5XeMkpKeI5nbgbRBdnn0di01WV34B3Mp14Jz+ca+QuZJXVHCGy1/el+cU7QiqI
 gRZ05egnJBkdr8VVZDg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxMyBTYWx0ZWRfX3VfxMHIL0J2F
 s1jCM0dd6agIlyV3ktWJgevSPdE5nGzyvz6pu8XoQjTKhdIK2d/757C6lIZ2T8yX5bLhlF+Z3Jx
 yIpmQ6MchxgIyWKyMXn5uo8XXntGYRo=
X-Proofpoint-ORIG-GUID: eq07I7BVkEw7M4wsPmXtvHor80NHLG5o
X-Authority-Analysis: v=2.4 cv=P86vFSAu c=1 sm=1 tr=0 ts=6b28b1cb cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=Z36gonn0r07qtq3M3AkA:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: eq07I7BVkEw7M4wsPmXtvHor80NHLG5o
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 spamscore=0
 malwarescore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210013



On 12/20/2026 6:26 AM, Jakub Kicinski wrote:
> On Tue, 15 Dec 2026 02:15:07 -0800 Luo Jie wrote:
>> The IPQ5210 SoC integrates an Ethernet PHY whose registers are not
>> reached over a real MDC/MDIO bus; they are mapped into a 2MB AHB
>> register window. Each 16-bit register occupies one 32-bit word, and
>> bits [20:18] of the window offset select the MMD (MMD1, MMD3, MMD7,
>> MMD31 and two debug ports) while bits [17:2] carry the register
>> address.
>>
>> This series adds a small MDIO bus driver that translates Clause 45
>> MMD/register accesses into offsets within that window, so the PHY can
>> be described as a normal child of a standard MDIO bus. The PHY address
>> is not part of the window, so the bus serves a single Clause 45 PHY at
>> address 0.
>>
>> The controller takes the AHB clock and AHB reset for register access,
>> plus the system clock and system reset, which must be enabled and
>> deasserted before the window can be accessed.
> 
> Please repost this after the merge window. We seems to be missing some
> acks, and it's late to add drivers / kconfigs in this release anyway

Understood, I will repost the series as v3 once net-next reopens.
Thanks.
