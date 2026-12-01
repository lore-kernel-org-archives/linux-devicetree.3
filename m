Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129051;
	b=eduMHuAlcPSerpziIO7Z9Tlfoi97I9hPjZdQumWdAelsW8Sg+cKXWn2m2Ymo12nsEExZ
	 VXqg/cbt3uV036qZy1KqBiYahaXorrstpUqsX7XYG/T2OVk7xGt1kufHpRY5h9strX+sT
	 p/QfCne6W+cKXXI0ibrta+LVbSiL2KAHv2LX/zA0mSCCYQ9Werttud5XsjFQ9073G9xOa
	 qpK6A9IyTrSehC8yqtiuwsCMhkKgAfHVsCrrunpYiQv7OJ/vR6dDqRR8tj3Eq2ia9ulvO
	 UgHKEaWt9qM+MGFYPFM3AVBuMiLqIAZdR/izgdN7n5odXILVPG23R7uQc/xEJg/r92A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129051;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3zHLy1baubF3+QRYNQ7ilEoneTwNgvred9CIF16kuOM=;
	b=o2eixU9Y4nk1B5T+MbKyh/oRp2MagZYUDOvqw9JmwAV9DO0ZLTysMLSqaaHowqdYW/o7
	 kfX0EzsjWvH0AlcWWV0njia9VYZ2B2igv1LT6tig4p6idldSsEy0/cze7HvwsbISTq6HF
	 fpUdHgJWhOHSjfnC1zSCvefZEROuZi1LilybFAbTgwLERmXXr8qUeAcZ13/lXrqEs1wY+
	 zfXtQELj3LNVPeCcP+JwxLoiQV0ti+REsPY29Y/waDvJJjQrjW+Bqq4LZ2ZhxRbA1YOUK
	 JCfdKyGLKxBxuAo7G1yd0kuFhV15XX1ggPcfOX6U/PQ8y4DtYrWQ9Q/RNoGS+H7/KLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e1yRDC3x;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aqHkAJzB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ADA5606A6AC
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 12:44:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ADA5606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e1yRDC3x;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aqHkAJzB
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQ7MR1722698
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 12:44:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3zHLy1baubF3+QRYNQ7ilEoneTwNgvred9CIF16kuOM=; b=e1yRDC3xupgUAdIu
	hhrX/suJRPwlS5o8viTqnRaVPSbtvsqDf0Z4LdUJj/B2VsUvoZVUBVgSLTP/cjM5
	VBQ+VkIhYUtKG9gT7XIIspRTXulXuLG7gRdt9ek1WPEw6+pefFi0lUi3iiOdlxxB
	h57Jpohobwf57LDHloizk+P9xRGawioM1J1gflzQfG40PzBAM+fQSzD5okKrdoPK
	vB9366nbPnO4W7DWp3cITi3UB9jPp6P2b6LanxVQWubDAu+jo/0S6foYqJBKe4wf
	AvErFFe6C/C0fwR49NLhroZQvOnr51rlvfbgkYC57HlTskgoZDweyvGfTOZ9Fhb+
	U3N93A==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadhf2a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 12:44:10 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d2cabc2086so393959137.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 04:44:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129050; x=1796733850; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3zHLy1baubF3+QRYNQ7ilEoneTwNgvred9CIF16kuOM=;
        b=aqHkAJzBFjgKOU43NXcBLsffnHPLbCHnw15/PCN3NqEGRaQj/iNxXBJzZ0MxIP0RhC
         Gcu1F3QYHGBNvnPT+pqr5icCw/anw6rcJeFdXp0bwTHCfQxyB6gyguqLgM3tVuRGcE3O
         QJ/eezI1dMt/zr2sqr+XxTjSXpovhdwXqaslMySYgaTU5RmZ0sXpLMMYV9edshl+nuXc
         Hx163k/tBZ1iKOk7iOU3WpkVbw/o8BrTydSEqP496DHkjsTjxPwmx4KHlt80QM/hIIQ7
         Mr/fLrrK/HAIBM3k5w9rPzZbqjAuCzPvr8FiCw0iaT6u8guidOvPkMOlCY9b7iFkkCE1
         AEsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129050; x=1796733850;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3zHLy1baubF3+QRYNQ7ilEoneTwNgvred9CIF16kuOM=;
        b=B2qFCuEZc7z0Uw10lCY/XCTEfeKGfJsDJIpf+E04clp6okgQ6XdZ6yb/z2UdWjjdq+
         iw/hhLZzuczDS2RrJ08hfSi+rwMRClS8w76UxLBPu5z3VY+NHciG3p7E1TKosfkwNoCj
         sXCiUnZonheby/T4hgTuUR4DSifNOT519i4V8eRdxZp2UmWwOoISt5lEQTnXBvD5spqW
         RvZm9xwnbVl1gb7acw9uvq1ljI16Sli8dzLctKxVfPfy8FGVAvvoX7lzeTj6/voMtAip
         X3bHaTHt+Dc7d0Y/wSkl8XWkDo+YQPJY3P0IjWM2PMKiiHNRZ8dZE6fsUEkdu0X/UZ2X
         uk1A==
X-Forwarded-Encrypted: i=1; AL+hErG9wtvolWaqV5yQpZDTZoz9hibSRtuB/BLT4aV+Q8U4uLs9gm/G6iSpO25iVQ7Y5lkhxtdGHFv6yui/@vger.kernel.org
X-Gm-Message-State: APuU4Z8HnBAk5MKAvlU+cfgqF4EuNbccuxVJlLqzT3x7X+W+BOOHPG3X
	0ki6YEU4zIej/im90qAUBUOJxXSd/wMn2HJeBzF/cH+mRCV+MwE2ezv4xxqjTViLzI7am8AnYCG
	gThIytDVeCA7iL+hajwu4u7GR5OQjcoTDAjt54ZZa54ubCtCYfUy8q4jk1w4n2obz
X-Gm-Gg: AZFdTZfq6GCcQQOI+j3ijlH648R/n8W+ccTXRTe8uBbgx5LQs7GWlyGXHvRNba5KSq7
	6BgzZJmZ8Sae9Php4x7B87eOAKZSkAikzUHBogXSAJ961yzv7y6PMro5SLeGjxdga9NCXNgmxo/
	Dn/viFb54RP1z8p3i51xz0Z3d8FI3TbZoHHcMfqO7Rq2hlzGbectu+ViKQ9LpkERxf+hWGtyWPS
	hAeAKhp4ZUAkJpC+0n+0Md1N6bmSG+f6LoJrM5RGzNnXFbOMexx/8G89oTR+Tl116dUn4znU1Qp
	EBKzL3av6kxhUyrEcGSwilUlNmgDEOaZV8GmY1tC+1DNssJsBZPnuNcPzvIGuLa3EsWQG/uETwe
	Ayrc/T11sFXF1bQ0f+4oGlbEyuKNyUYujjkknDcvidQh5rVk73nvL2tdJXKMPVd7a8l09Cw==
X-Received: by 2002:a05:6123:424b:20b0:5c9:91ba:5d7a with SMTP id 71dfb90a1353d-5ee8adf2d02mr25505672e0c.1.1796129049598;
        Tue, 01 Dec 2026 04:44:09 -0800 (PST)
X-Received: by 2002:a05:6123:424b:20b0:5c9:91ba:5d7a with SMTP id 71dfb90a1353d-5ee8adf2d02mr25505656e0c.1.1796129049190;
        Tue, 01 Dec 2026 04:44:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc5396sm1242375766b.58.2026.12.01.04.44.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 04:44:08 -0800 (PST)
Message-ID: <3ab7abcd-c8c0-4284-91ac-73983d938a82@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 13:44:05 +0100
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
Subject: Re: [PATCH 4/7] leds: qcom-lpg: Add PM7550 PWM compatible
To: Vishnu Saini <vishnu.saini@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Pavel Machek <pavel@kernel.org>,
        Griffin Kroah-Hartman <griffin@kroah.com>,
        Florian Fainelli <florian.fainelli@broadcom.com>,
        Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-leds@vger.kernel.org,
        linux-rpi-kernel@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org, venkata.valluru@oss.qualcomm.com,
        Jessica Zhang <jesszhan0024@gmail.com>
References: <20261127-eliza_disp_all-v1-0-a18be7f65fd4@oss.qualcomm.com>
 <20261127-eliza_disp_all-v1-4-a18be7f65fd4@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-eliza_disp_all-v1-4-a18be7f65fd4@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: VNKAbkM4Xru-IksVWcZuhNu67IuKDs49
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX8QA/Hj9sejrN
 oJ6c/qQOuoiQGcjn1vQJeYLaEPdPCYIjpvwTrhdkoxM73a00gJc7wlOVV4tPaz8W+8bHM4XmQIY
 FOzIsBoOtZFxtFS0XV7HhKOFPhHEcRiBBVleiNr3xSm3nMZ29iSGtqBbZzVzU9PnkrBH0wZ8mRs
 ucsUV7hbt0PYXjwBcyOU296CfRL2yKlRTnsmeAN+lWRr1ghEZOWskfWNlJV7BNJcDVvL7VHv1rS
 3ash8gtTDOPegp+77NPUjyqg6XPUUDixMTmQGyhsU99cqjeRTp27YtGAJ5c5CEmwpv2xuDxoKDa
 lYdL3VpXtJjnoYY/jUu6pFiZtt633VvXjmNCLLA6rEfLkWlymHwBSoZDRwMf69aVPnLNDv+ERAJ
 STuuM07s8AgrqVmDpD+Zr7lpLEm/uuNDDIyGDTLK8vUnGWzLe9ZWZV9QecmDzUjSruOIuMRPYe7
 bgAn4y1ZG1vuyPtFDjg==
X-Proofpoint-ORIG-GUID: VNKAbkM4Xru-IksVWcZuhNu67IuKDs49
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX8KEV7ZJjuJjl
 W2/+vxCoX68iagLYXZmfrBTiE0dtswQofGf5EIgRctxsHx0L4DPCsMfrDWWqUAIPBZypBkThm3w
 Bsugr9YzZrq2WSAwZZ4xh7lTSzYrkRQ=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0ec11a cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=cXa7m5GcArKUln-XBakA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050

On 11/27/26 9:49 AM, Vishnu Saini wrote:
> PM7550 provides an LPG block compatible with the PM8350C PWM programming
> model.
> 
> Add the PM7550 PWM compatible to the LPG OF match table and reuse the
> existing PM8350C PWM data.
> 
> Signed-off-by: Vishnu Saini <vishnu.saini@oss.qualcomm.com>
> ---
>  drivers/leds/rgb/leds-qcom-lpg.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/leds/rgb/leds-qcom-lpg.c b/drivers/leds/rgb/leds-qcom-lpg.c
> index 98e39e03b9a1..6c9cbc75bbfb 100644
> --- a/drivers/leds/rgb/leds-qcom-lpg.c
> +++ b/drivers/leds/rgb/leds-qcom-lpg.c
> @@ -1827,6 +1827,7 @@ static const struct of_device_id lpg_of_table[] = {
>  	{ .compatible = "qcom,pm660l-lpg", .data = &pm660l_lpg_data },
>  	{ .compatible = "qcom,pm8150b-lpg", .data = &pm8150b_lpg_data },
>  	{ .compatible = "qcom,pm8150l-lpg", .data = &pm8150l_lpg_data },
> +	{ .compatible = "qcom,pm7550-pwm", .data = &pm8350c_pwm_data },

This is out of sorting order. Are the PM7550 and PM8350C blocks
1:1 identical? In that case, you could use a fallback compatible

Konrad

>  	{ .compatible = "qcom,pm8350c-pwm", .data = &pm8350c_pwm_data },
>  	{ .compatible = "qcom,pm8916-pwm", .data = &pm8916_pwm_data },
>  	{ .compatible = "qcom,pm8941-lpg", .data = &pm8941_lpg_data },
> 
