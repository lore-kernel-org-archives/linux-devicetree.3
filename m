Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505374;
	b=JD/o0XjxeOq/nbHFLG5i1xhal2u/l+TRLRvTr4LiCK9jCjA9hN8GhsJFoxmD6JVu81dX
	 4bHjzS/wEHqgSbC1+SFT7JekPGBfw3cXVR837Mv6bhbgamumt27qPBM+xnvBA4VSgzVcQ
	 TXaDTD1SbFLWWrRk2kGM9o+5YIGoCN2h1sTL+BV9l2XFKNWquLcIBs6ieggc6mean36SH
	 PiPOmuzSdLXMJXhjJJFxk2zHytsEKTHUb+u7fOGO7hf7rbCmx/0XwpsuPMG5r7/UfnKvZ
	 QrmqP0UKC2S/hEiZMflV3QEwq7BpZ06JBSuAMeXxy6FKVduiUs8EgUKAtchVlN0BxYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505374;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=amMo1IZ8rsF4RqaA5ci+QKDY0hx80fKp+Po2XGmfelM=;
	b=ix7FOgo/wdSTWIeJKgsUwtIRJL8oOBjyR6Of0dsv0rYk8vLaEOmjLrlLOTAfdpmpso32
	 orvHRvtfU5IAzSZqnGJ6sHO5VJVcceouZLMJn+MfqzyWbl47PAdCSIfmf9aGCAOTvfEuf
	 LU8q8DFOt6btOru3CEHF9pJ9xLSg5LxmZeKs7bk/IibyviGpkPswcK/e8h81cu3TxXf2I
	 poBgaV0plfgzXrwbOft/z36y+DB/a7l49yBApqxXbNZXEZHh4NAE5EImVtDKuKFIh1mLR
	 D/H2oWOCN7y/RQrOMedQyOgcqUv9X1vA4OexYosC4aNsMupDDDNJK8PAwueCX73HjUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LMzSs3QZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XbiSZLfq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEDBA606A332
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 11:02:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEDBA606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LMzSs3QZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XbiSZLfq
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHAoKZk310302
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 11:02:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	amMo1IZ8rsF4RqaA5ci+QKDY0hx80fKp+Po2XGmfelM=; b=LMzSs3QZKqe8z+02
	EQ5joH8Kg7dPuS9QyIxj2ymCLX2BzaOVKeic/Ik8uSSiHjPwQC+GJnw7clTQS4/T
	q2fcNoS49+Z2NhvyJDZC2yqFf6zhvQLD12oizxabytp9SV7DiBGTS6qvOr6Q4rIk
	ujJbJ2sAqM6jb54Umky/+LXQO7hwLEc0RTfh4fExG5FQfvkHZ7UdcLUSCvqrhwzj
	oT4dESL33VClF4B8u8x7NORMNdguOuzKzghWw48867Mf7wfPwC+/F4L9SswmVEjf
	VZ0VlzMRw4lXzr3/horHxKDiAzZ6kiQRFy7yEbp9cn2Wr+Ae+I3gIbSUeWIplpUe
	0V2Cqg==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdunr4uv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 11:02:53 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9a17e55fb16so12285241.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 03:02:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797505372; x=1798110172; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=amMo1IZ8rsF4RqaA5ci+QKDY0hx80fKp+Po2XGmfelM=;
        b=XbiSZLfqMIV1sjrOTI0kgSzcN8EJbeU3KyX6IV1+tscJAgbTbHqBTew6UNEA9JSDCb
         7qf3MPTuMMO4yOR12iQ0D/+3txZbo9i1cDhwb2bN2qlylrBlCGel5w2/r/ZC4VVbG9Y0
         GoNrf/GbyK2JR4NEmOg0YC5VbWGsvIyNJu4SAXFVlF05pYHycT85QL/gZUMQCveusiBW
         WApVAAifrao5JVxK1id6S/KhZ0eFWNZ9NrU/H04FYlivOir83ugkmiFhqTnZ6BnGJlWv
         086SvO9QRE3RwNgW+M5KIJf2ifnK71nJpjH5A0BsJe21BpQHHiRkreuhT5O8MICojK/Q
         xvKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797505372; x=1798110172;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=amMo1IZ8rsF4RqaA5ci+QKDY0hx80fKp+Po2XGmfelM=;
        b=xjjPFrpq7MHjbc9ot9bYUvI4liHFJu5J2JGz0/wpVZfwlOzCCwosCOV5Dv/FuE55X3
         aqboPZiV2JhvlWlzgb9R/ZZnksP3ZUa7WeR9ewB8l/xfdpb/vQEvO12WDH9BCEuJyJF3
         5NrvtdO++EHybOIbpCmvPQChD45nxZ5snnrj7pZuSxET8L/Ca7UQ7PbZV6FQd/sAt5uB
         6OOxKi6yLIS98evNyEfHUkjfgLrnlHjPUVbr4YbT03KYnWlmoJfsQYQSADlAMsIUzt+V
         msVtH3wK3PlbhzlK5i1CsNwSUP3SQslsCMs3ZGLeqLLabXrmawRInui9AIeXeRK9HZNG
         bzqQ==
X-Forwarded-Encrypted: i=1; AL+hErGXKtccCwOqrq+7TE2ydU/R2hFgPN1bjK0JG6A0jBuUTP1c1Uu2I/f+3efZ2cNVSuKhkxgKc1Q/wnbI@vger.kernel.org
X-Gm-Message-State: AB4q+uFGSRjRsoPivZKSciYlIIzQeZzLZP4B3K54QZHPKKavMuG3mHSy
	tK5toT8E2n0Dq60zgPJF+BbRJweib1H1EI3cyAF8OzWUkdtL+g9KXq0MWUgghY8gQK3n52hUVVH
	ZECa1kagsRBo3VVSL9va4R2qWP0CzNCjpc+CV+MBGiuP86hyxkM5H9LdphjEeaakVyT8CmsaQ
X-Gm-Gg: AZFdTZcVDxUYtixGpFnwa9dBad4ae0yoeduiUfV6LTXbYvuQXJqOaq5qyYOAkOqahm3
	Zo5el8k/Ls3m2VyJz+Vk5J2LsNEVpQWurexSowxdll0/nvls0DaJ7rPvSzAHL4kmGAHmq753dis
	7ojFVi+pLmXfCYWnrv9PRJ7figeoX66sSVLav1CNYKR9rf0YJpPIfVH9RP6pbpBzLfLlSUp10m3
	HQ6ymkWXElSZkGT46VSIH1uJzw7+WXtsIML1/ebvHlZRpNFUTqVqo8qm/xa8FLuemRhJdmC5D5n
	eeMnMf73cMjdj8TBw8qOiUV0BXVwLX/VXNUaoamG7YM7Jvi1qIJSSgIaCa4pd/rvWx0/qFpG5WL
	7FZL4P9idGLEUY0oAV4TIWFVojoZ38Vie5DKVt1v95K82KDxyUpE/+1IEPKsMjtvEl55NQCQ89e
	Whbk3CXQ==
X-Received: by 2002:ac5:c7db:0:b0:5f0:394c:1d59 with SMTP id 71dfb90a1353d-5f1bfb65112mr245341e0c.5.1797505372134;
        Thu, 17 Dec 2026 03:02:52 -0800 (PST)
X-Received: by 2002:ac5:c7db:0:b0:5f0:394c:1d59 with SMTP id 71dfb90a1353d-5f1bfb65112mr245316e0c.5.1797505371624;
        Thu, 17 Dec 2026 03:02:51 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada42sm165025266b.10.2026.12.17.03.02.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 03:02:50 -0800 (PST)
Message-ID: <5397149c-5ce0-4519-975f-fadd8d94e2df@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:02:45 +0100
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
Subject: Re: [PATCH v4 02/12] hwmon: Add Qualcomm PMIC BCL driver
To: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-hwmon@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        mfd@lists.linux.dev, Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
References: <20261005-qcom-bcl-hwmon-v4-0-50b9a8c730b7@oss.qualcomm.com>
 <20261005-qcom-bcl-hwmon-v4-2-50b9a8c730b7@oss.qualcomm.com>
 <b7bc5c82-6812-4df6-9820-122a4c957036@oss.qualcomm.com>
 <f51b9be2-acbe-4d4f-9f81-bf5b289eab0c@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <f51b9be2-acbe-4d4f-9f81-bf5b289eab0c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfXxWjpfhrjOWls
 UvyI8KhN9R2PqlqPayvPu1csPDChZ3zWPYpv2ZYohRh3CHIFJti/O3uc2cCc1O3JYGIu0BIDGtZ
 /I4E8mBSTfGsVOC4wzQ3YuyDH2DNyKA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX6EfWdOwDSA9q
 bXQyFGOKQoxRHrSUQHci20ay0cKOAKJauiqoZiw9y9TE5KTz8Tz2n050to2YkHUeFVnr6kGOgrl
 +xMhQINpBbzCO4gQJhIHWabpHRIpGv5x74wVLiM0COgs81EelfuopxRSdjDhf81MqYLL71lJ+U1
 idMStLq7u4QnvXukvh8BR8rh9QGlnAvFuW3Aii32PyFXqxBlgqFFB+tuOQWXb+SQBoKHxGA/M5/
 L4tLHRTEoZEI9FlZZGmqGnzxUhqzbm/IuHKtBdhT80dq3dgpl4FMTUflzvexnktKMC55/+O5UBv
 uIM8e6GenwRWI/M+xDU0GaCvldLK6i5QhRuEThWsxNakikwc81/HZ25RYXH5SeMAPQ/JvGiAjmM
 z5ZFqzmzb25LF8aFJzdYN8Huw658Gl6P0I2828RjWHJRmZSmK8tn/evUzEfO4JgVr71agt0xM6w
 7G7RbDkXJDJc64jtb2g==
X-Proofpoint-GUID: goAYo8lnSWnjIpTm6K1haXGHYdgV6E9G
X-Proofpoint-ORIG-GUID: goAYo8lnSWnjIpTm6K1haXGHYdgV6E9G
X-Authority-Analysis: v=2.4 cv=Aq97T+9P c=1 sm=1 tr=0 ts=6b23c15d cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=hG5dBH4lKWRV_VhdSXYA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170042

On 11/4/26 1:26 PM, Manaf Meethalavalappu Pallikunhi wrote:
> Hi Konrad,
> 
> 
> On 10/12/2026 4:59 PM, Konrad Dybcio wrote:
>> On 10/5/26 2:24 PM, Manaf Meethalavalappu Pallikunhi wrote:
>>> Add driver for Qualcomm SPMI PMIC Battery Current Limiting (BCL)
>>> hardware monitor. The driver exposes battery voltage and current
>>> monitoring through hwmon interface.

[...]

>>> +static int bcl_hwmon_write(struct device *dev, enum hwmon_sensor_types type,
>>> +               u32 attr, int channel, long val)
>>
>> Do we expect userland to program these, or are the default limits
>> sensible?
> 
> There are some usecases where userspace needs to modify these settings
> like in different ambient condition.

Can you elaborate more? You're adding an interface to let one
completely reshuffle these settings, so it'd make sense to give
some background

Konrad
