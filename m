Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833812;
	b=imzrBpHvikPCjDbYkkYvezxpM+x75WYjXV+RMTqscomlNcQu4BHAlfGcsydNBxJvwdhf
	 m+iphehGN7xT4tZ1sD3nSlke/qX4chtXw+zfWPv9iCMRAwCP/Hjads0GnRaBkimGmVX6h
	 p6iRdcn4N6hPFMqK8ab/47tUn2QyA+va24tJPumLOK+NNAEC0BbUBFnc6RJZHK8JacTfu
	 7myH9a8MRbvAeBSX5gUQkX2bshl/fnIOHkwe40x5/LzmpIn54NXjnrevSXPwmB+cO7rf/
	 AEHWQDWQGQyYU+Y+EYEi3WQNSuwTHs5Id7OJ0YJgsGDc1yxrlw7CiG4Ij9cEvINcedA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833812;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3bQlxaJK7tbzcjei5slJ7PBtbSX5mqDGF5M5nzRss+M=;
	b=ga2R4360daSCwXN97h/2jKioPmjYOuhrNOZ1Fi6nTehl0nkJyzwWCxVz5cW2iAFvorRH
	 mFWEKsGfk6fb7ap4wh232gkJPaO9qIx7iDjpKbps6qkz7merwJ8LTy+oxNjdxoCDJNRjv
	 S73kUSX8rd0cTu36Gr/1Y9LfHeHmpCM7lfx83R9HJ0c3C6+eHnDB7LTsXEx4Mygf9oz5l
	 CQRN5TUgHJyXb0GepwOOAhR4e3ZgZmNek8lXHBQqDNSOjYBxZK3RI2viIp3WuR3sldOvT
	 +oEUJyIycezWxpMKRQhPMa5ZVREK7rYCeum66oOUKMJcUgGHj95y4B9fLguim7cwlpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="PQb86/C5";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hBLToEZL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AC15606A6A3
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 16:30:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AC15606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PQb86/C5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hBLToEZL
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Ee0DR1658572
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 16:30:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3bQlxaJK7tbzcjei5slJ7PBtbSX5mqDGF5M5nzRss+M=; b=PQb86/C5gZgFcGbL
	I/G398FD46qrO+Iqv7YlUoJIIkpRaJHU8OkRB4fNpQMqI8V/w/eRghxHx882mDHi
	1gE/ve9KpUfzA57PwkViK/MFQ7zw/Rw6au+5yiDtWmaVsKNDuL5UBBRDRQgO4I+O
	On6V/zFGh5InX3Obbr9RXhcJWvPRmUGdwf2LUp7ub1F1bi6YMP+RJjoYYf8jEWaG
	imOgOTCSNEZi1wJav2IusDfOnngcT2rS/PuDC1GPyXcWlhrWWOwhKMDBb0JuHMTF
	6hPC2w3RQn1X5tItZpAa5BsPrHAeCzYRm3cFyxn2Ahwr2Gc2IawtTSh8uBcJvKBs
	kenNPw==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8xv8kqq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 16:30:07 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f01b01499bso22087e0c.0
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 08:30:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796833806; x=1797438606; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3bQlxaJK7tbzcjei5slJ7PBtbSX5mqDGF5M5nzRss+M=;
        b=hBLToEZLsKvpJY2RCBcuTa2bGCyPT2S1GgReFIbwS5SGAV2vY31EoECvSJdwISsSXh
         Wq0+SkQBfvJHSJLVlbDFA4fA4aYabcr5LJkNQz0weD/9pX7po4N7VRb/BEJU1wFJJHsP
         QRJPSf6GqU+twLELw7xVXWXeFML+JuZiYk11us8zLsb9YKIGrBhVg9GcwOg7TrejKBg1
         y9j4MAXAfnhhoMpXB7PEyAZbNw8i+SXrTUA6pmbqdkZ6/WKMiA3MdmelQI/i5Z6xjK+I
         a2uT4mkxa+g8IjA5oWJuRe2UjmThg0QmCXRVUOQYZTcNg1262+lCbQX/IwOb5rMLsGgF
         uIKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796833806; x=1797438606;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3bQlxaJK7tbzcjei5slJ7PBtbSX5mqDGF5M5nzRss+M=;
        b=KkJKtOxIzLLaWZNSDUhr3RCrUVa5jhD8uxlSyjTTQK49SWdsEwTzED+Ly8EEtdaPLN
         0kNQUT1+meAmCG2rFTeSO0XUJcSDi8F98bnK1DLz2EGhaM5cX+pjypSfDP0/OtezKr2E
         0HZluroo9k/pLCIb0hAPJ4S77NT7rH0dZ3IhGF5Y5smXvsSk91S2TYlyECgJ8TOhfZkZ
         ERtgyNm3nYfI5z9kF8kD4mmzjo28egbfYFjevRfgLz3aDqeIDv2+1p9qPPJKa0i0tHE8
         74se5mZnrlO+UE8IDHotQJdXaLubhmoKtPE3vuEBkRtKkpdhGdHPUF6GUq1ccI0ZpzkW
         f93g==
X-Forwarded-Encrypted: i=1; AL+hErHscTXlPxgYEbxWbTADIMHyV9xoMGnGTQApb1Y/VR2lyFVsD1O5eCibuOKqNkK6WI/0etsWX2Bs1PtT@vger.kernel.org
X-Gm-Message-State: AB4q+uHwBuIqLYJFj8VxQw6HWjBvmjNpZhCL4hfCuY7tfQzgo1ld896q
	HLcQmmDt/F0xLdmqLqXp9tFLF7DvMMbl5wA+hqUMMA6KsHWACzUv3JW2PV0FOqyyuWfbIjEaDBc
	gQdanm5E7qUc6WZOrpPgCnp5/8KG7R5dd6DLmIUQvhsZhp4fg/nwO+w2NFOF9WoCGQvSGqmhj
X-Gm-Gg: AZFdTZczQqy7/tRj6eR8avWEaMk1MlaEaQX41gGo9x4LbdWhGX3BcCiiTIBgyHAsLok
	f/hun0ao4I9/YZLZZaMzVso3uPqENpdRr0SIYp8NbVsGa0ymt1HpkvLmpLcu7sXk07qNxGdCqzU
	8Ylr/8U09ZphHFxrn9mlPfUFJfWndJ6Gq+vPsl+07copLm3ztLILW/OL/hT1Kgh6s1sNodmRah8
	Wq4nyAjcQAlPfEgZ7ybM0V/Ndvpvmp3GW1+70T2vYTfBh6DTEQTjdNzp/g9277l352Kel4Wwoi4
	MWWYSMk6es6rcUjeqZ5sITtnIPYf7pr0xeg69q96C1Rf6pVGADHP5xFiqGEpixHHNY/QY4MlxNO
	8vJreOjX+8MyPKHqtZpK2gV3vxeI676cgVbwCGQF6HscVDWsp/9S4OLy6gECNQR7mWSmfUw==
X-Received: by 2002:a05:6122:290e:b0:5f0:4bdf:8088 with SMTP id 71dfb90a1353d-5f0566112bbmr1188290e0c.2.1796833806347;
        Wed, 09 Dec 2026 08:30:06 -0800 (PST)
X-Received: by 2002:a05:6122:290e:b0:5f0:4bdf:8088 with SMTP id 71dfb90a1353d-5f0566112bbmr1188251e0c.2.1796833805903;
        Wed, 09 Dec 2026 08:30:05 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf7e82sm93382866b.38.2026.12.09.08.30.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 08:30:05 -0800 (PST)
Message-ID: <ae7229d7-4ba3-4bf9-a0cd-cede853ececa@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 17:30:02 +0100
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
Subject: Re: [PATCH v2 2/2] power: supply: qcom_smbx: Add PM4125 SMBLite
 charger support
To: Raj Aryan <raj.aryan@oss.qualcomm.com>,
        Sebastian Reichel
 <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Lee Jones <lee@kernel.org>, Stephen Boyd <sboyd@kernel.org>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        mfd@lists.linux.dev, Rakesh Kota <rakesh.kota@oss.qualcomm.com>
References: <20261126-smblite-charger-for-pm4125-v2-0-20656509518b@oss.qualcomm.com>
 <20261126-smblite-charger-for-pm4125-v2-2-20656509518b@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126-smblite-charger-for-pm4125-v2-2-20656509518b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2MSBTYWx0ZWRfX69ZAtfC+OlDv
 ZWvTtt/PKb1uVvZSHEGRqlSF6lDKAm08d/vxsHrlPNj249avLJPkoDFsDbd0gHIblbQPVDBdIEy
 7yMr5CeIbzch+Fp9Q0dQbbkxGE5cUa0=
X-Proofpoint-ORIG-GUID: v0PjkJ-ii9XrpE6pj8EvGpYRxucpgGZf
X-Authority-Analysis: v=2.4 cv=Is6L47/g c=1 sm=1 tr=0 ts=6b19820f cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=8NlciCWQKlyw1jTXcS8A:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-GUID: v0PjkJ-ii9XrpE6pj8EvGpYRxucpgGZf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2MSBTYWx0ZWRfXzAVRc9cMzcOc
 aNKrw41Y/iIcZ9/tPk4rCTYQ3bnWm8LeYS4gPhrl7IfO+EJdKam/VKYOhTv4MLOymcHdJDCVoJs
 rVTmgmnX+VicjmG7aas9O0PqOBZXcyXGB/xj7a9fL9t1/FmXuFpzhzYzWuWT5UFO/HeriujZdTa
 qJvraepP+TsFuIiIrjSdKJoH/yaiBs4DQADrVSnTzsT9o30aeMJZ9qo2oSrP7G9mZIg5eeAF/5T
 /s7Rzxm3uAiXxejd9hpyuM5oYa22w0tFsYkkIyEGaqNIRh3DpLWLbAjG/LlAp06CAganHU1l+ts
 h5rrp4/bkzugIVWm3YMTucjntdniCctqFzx4aavm6zLA4DLmO6Bsvq7mwmUc1KxZvd1Tqg+cXoS
 /EHEVBCqf1BT5LG2twUG+yy7Ni0foQmRk5T3V/MQ4BVQCV0q1of371X/L69m9+658w+EQvdMwbe
 JbVbvxJJwu2bdaQyrXA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090061

On 11/26/26 12:00 PM, Raj Aryan wrote:
> PM4125 uses the SMBLite charger IP, a reduced-feature variant of SMB2.
> While both use the same SPMI bus and driver model, they differ in register
> layout, status reporting, recharge mode and JEITA configuration. Extend
> qcom_smbx to handle these differences so PM4125 can use the existing
> charger driver. Select register bases and handling based on chip->type,
> allowing SMB2 and SMBLite to share one driver and power-supply class
> device.
> 
> Signed-off-by: Raj Aryan <raj.aryan@oss.qualcomm.com>
> Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>

This tag chain is invalid - are you missing a co-developed-by
(signifying pair programming)?

Your (sender's) s-o-b should additionally be last in the chain

[...]


> +/* PMIC IP types */
> +enum smb_type {
> +	SMB2,		/* PMI8998, PM660 - SMB2 IP */
> +	SMBLITE,	/* PM4125 - SMBLite IP */

Avoid tabs other than for indentation, please

[...]

> +/* ================================================================
> + * SMBLite specific registers and base addresses
> + * Source: downstream smblite-reg.h (qpnp-smblite driver)
> + * ================================================================
> + */

Please follow the kernel coding style.

> +/* SMBLite peripheral base addresses (PM4125) */



> +#define SMBLITE_CHGR_BASE			0x1000
> +#define SMBLITE_DCDC_BASE			0x1100
> +#define SMBLITE_BATIF_BASE			0x1200
> +#define SMBLITE_USBIN_BASE			0x1300
> +/* 0x1500 (typec) belongs to the qcom,pm4125-typec peripheral, not this driver */
> +#define SMBLITE_MISC_BASE			0x1600

Do not hardcode silicon-specific bases into the driver

[...]

> +/*
> + * chg_base + 0x60 = CHGR_TERM_CFG_REG (termination current config).
> + * SMBLite has NO pre-charge current register at this offset.
> + * Do NOT write pre-charge current to 0x60.

The last line is at best unnecessary

[...]
> +	/*
> +	 * SMBLite vendor bring-up register writes.
> +	 * These are undocumented initialisation values derived from the
> +	 * downstream qpnp-smblite driver.  They are SMBLITE-only.
> +	 *
> +	 * Float voltage is NOT written here: smb_probe() programs it from
> +	 * the battery-info (or leaves the hardware default untouched if no
> +	 * battery info is available), so an unconditional write here would
> +	 * clobber that "preserve hardware setting" fallback.
> +	 *
> +	 * Charging is NOT enabled here either: smb_probe() enables it only
> +	 * after the float voltage step above has run, matching the
> +	 * downstream qpnp-smblite ordering (fv_votable before clearing
> +	 * chg_disable_votable).
> +	 *
> +	 * IBAT_STATUS/VFLT_STATUS (chg_base + 0x0A/0x0B) are read-only
> +	 * hardware status registers downstream -- there is nothing to
> +	 * configure there, so they are not written.
> +	 */

Use AI responsibly, no one is going to review this mess

[...]
> +	if (strcmp(pmic_name, "pm4125") == 0) {

Huge "no", use match data

Please analyze whether keeping smblite in a separate driver would
be better, there's a huge amount of diffs here

Konrad
