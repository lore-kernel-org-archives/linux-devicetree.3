Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349472;
	b=iUcTVC6RKB0/HuuGkI232L4NXe48u1SQCJ2Z+Biujb1xGV6v/xkAfvfOmrGkHSORSWph
	 7+HDfISpEIwCUKhJaS+p5pCeP8v6fAiGWV423bsR+qeRnfz4dbAMTdoYiznqWjT8GYQw4
	 mVrScOIr7Hr2JYD9Z2FmXQ6sSP+P5P1bl+LibPS2XDuSAmCbJnYqnCkSGonp/SF52mZyQ
	 AtVILud9O6pUMbQ4fh/4bAWfrB/zvr4erX3Zba/sU2XwCyrP5aKG2jmMJbxHEei/jCggI
	 Ihy9drdaLJYo2cX6W1BdEVaCnH3hPXdcpaLuo5YBqDJEWJZSxnEQLtxNHiWdhYDqEqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349472;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dqVsfya3JEEdqJGp29tIhxGds0jystTQCVuwCwhewzA=;
	b=MjzI3ERWqJBiIsWDtJXchVxPkj/EjN0UXq837fGB9G2nmiG8HQE0hwFyh+NB8A89zRQr
	 htHgHeVTyzFd226qRfo6tajn13k5yohq56Hb2cMh5zD/m+N7ByAnbtpU/CGQ6j2flyp+J
	 LHsYcr19zzCFRkdszexcdrP89y/5tDjpL8wxig8qtCWz39ixdWaz2AggayEFlV6bunHqq
	 6Cwzz3EHG1EDFdBJvK9m1dKIf6bOEGvOu92JLMUto3N64FYgCJZKMylbj5SkPQpuD8Pfz
	 h4RUd/2L84fRSzS41C75HhuX4XlCBLAHn3YUeN2/ZlJZ1kHyAjnGdRIpWu+l+PHzIhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AS3bacoQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ee0xmffp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40C68606A32E
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:44:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40C68606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AS3bacoQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ee0xmffp
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD19bx3191731
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:44:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dqVsfya3JEEdqJGp29tIhxGds0jystTQCVuwCwhewzA=; b=AS3bacoQPmT6irs1
	BeFNfhNucCKfkKT5um0xUPzqFiGpiclxtXWTGP+SIsYplFoxy+oJ8DxSEOoyig1f
	eZ/udtNoewAVB+U+LySWiEWoSxpaOpLtgkiB/7c/lwbKYxRx50z0Pg1ZkwRpxhBK
	dTD+txXxmbqrwhcFcjHt8gp0eLUH083TCMezw4djbazXHOpfTs6EhovdFgKgJXFk
	JXRIQcJ7/mc2mvU4gPVUHh4UhQA0NzV1WDMzTUJP7PGrywuGGFOLcuFWPcO8S3ph
	r+AAvF6pQPp9WkO9Dim4aaxgGWYSSvhp4WTfICOV6OCpsntEnxia5Nu+BXwhW1B0
	xLu71w==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e25p8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:44:30 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-9906ce36960so34895241.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:44:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797349469; x=1797954269; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dqVsfya3JEEdqJGp29tIhxGds0jystTQCVuwCwhewzA=;
        b=Ee0xmffpOvw6U8bVEjtfpWFnFy6DGZQKyMd+cIEY/B/oGL5p7EorHCNcQt96aaidKM
         lKY4jrcrJcHYbagX8LbjNUOgH+41gZZst87tEkbJ4TNzTzTqj8zenNYV4WXT8Xwduv5n
         x7qkrSQiRGDrVrNZJgf1UX3Gyg+xLMH7Nia/Rx4IFOfJURs3Zr8Ei3qfnzbYfqRLmZPV
         OWZ9NAOF9VL4M4K6OhtjqsbQ3NO8yW3EGKZMpQ7KdQbGs1igHyx99LzMXTzGiLJREoz3
         eYSMuKE0GpsmD/qGz1qG2QqaQa0Innnuj9PTk5EZpG1dSQcOWC1jvH+mNGSCQaM1z7H4
         p2QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349469; x=1797954269;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dqVsfya3JEEdqJGp29tIhxGds0jystTQCVuwCwhewzA=;
        b=KBU4/T/Bka4dvoC0QDctSPPn9rD2kW1Hen9DfJgrbypycXU0bVAkLS+ST4cTmxG+O9
         JDqtd9X5nX8mlPc3wumoOTmQ24lbaXHAHnmdJFE+lU/kTNjk5nDmqb7MyzcZ6QgOT7IU
         2ejofuEV8mdpRIMSeOUs5QQ3/+IJhkmDNIzh6oYtE0ws7T166PmIiOIQ3Wlj5Zn+N+BV
         mfrg/77Bp9HZH30Z6WggYzqClSvYEFK3ADCOtdebocpGPtyDr3sl5dA7KCGLytFKG6fG
         9uvzfuSh/giggkw4w6MI4WQsqBS8DKbGUALdVbJ7AqKavQq3FSoxlvwjXtx4yQRyhbi5
         aY5A==
X-Forwarded-Encrypted: i=1; AL+hErFbgJn+Ra+hDVENrDWXGMJ7w4EF5DKgJ+YRbtFjLeZhXMwglw4HhqNnaVlncxcSq3VndFpsWJDnHzC7@vger.kernel.org
X-Gm-Message-State: AB4q+uGi6sDVkzJ2g4gpnjJWVenNmJOGzBHR1Lj+6dkhl9MWQMYdWGOp
	IkFbSB24M3JQto2wLW79SV5nQVrRZdhgz638LIk3Yq/3T+b6NqMAqKEI88F9ZD7n9pXpYwtEpfZ
	fY3B5hhGSbj0tWYNRA2ZiY+MQmCa3f+lOzdBIlTZhF8XEg6/Pil9tNSGQaKiwGkEt
X-Gm-Gg: AZFdTZcELcXvc+u5rzdkQI8c9yuehQjCTtPTsxzucDU0Fpy1LZjSw5T23DavNGDK/yj
	utPFTsWbooY7U4x2Ovr98/Gm1K19c4Vkj+7NRG+wXcC33dbk1WqGW0bwBSUi62YV2DcBqfKcVku
	7E0SZOW96C5YS2PrV1ejcYSz7u3JgpRlBxeAEu0ApjIryJi2ClWmy8AJksRQe3rmB+q5un4Dmz6
	TyTWJeHTpH4wyoucvap1pEFhvdsqoJiXywVtpMr05ctSQBpOmco86DhiVSc6TWsYYNQdd4RDo/2
	AI4PgB5IBZJgb1w/yJeT26/tAOvidYc0X3K0w/pJ78Z++B3VjWfy1iphggdTxT1bFjtkwywbafu
	UZHOGb7ITCA/BHl+B1mi7v7S262r7/VKPpVu46qZfLbCbo13/lx3ojAqf9i/icEqFmsWZpdI=
X-Received: by 2002:a05:6123:545:20b0:5f0:2fda:7eaa with SMTP id 71dfb90a1353d-5f1a17904e1mr1178388e0c.4.1797349469044;
        Tue, 15 Dec 2026 07:44:29 -0800 (PST)
X-Received: by 2002:a05:6123:545:20b0:5f0:2fda:7eaa with SMTP id 71dfb90a1353d-5f1a17904e1mr1178368e0c.4.1797349468370;
        Tue, 15 Dec 2026 07:44:28 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565791a2c1sm73606166b.85.2026.12.15.07.44.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:44:27 -0800 (PST)
Message-ID: <685063e7-269b-4e4d-8ece-94b2d19ec1a9@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:44:25 +0100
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
Subject: Re: [PATCH 3/3] arm64: dts: qcom: sdm845-db845c-navigation-mezzanine:
 add the OV7251 camera
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Sakari Ailus <sakari.ailus@linux.intel.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Todor Tomov
 <todor.too@gmail.com>, Jacopo Mondi <jacopo@jmondi.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Mauro Carvalho Chehab <mchehab+samsung@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261215-ov7251-fixes-v1-0-b7811cf701f2@oss.qualcomm.com>
 <20261215-ov7251-fixes-v1-3-b7811cf701f2@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-ov7251-fixes-v1-3-b7811cf701f2@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MiBTYWx0ZWRfXxEEBIMuLxY1l
 LhiBDB1/nFe9QCzs5NSOb/iAGsAO1JS+NIZ70V+ggqMNJxDxiQMHtFZN+32VdttDrSQ2GFli/AG
 OvJYKm4GlvqXvADml9jfBCFz9tPCyuY=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b21605e cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=CcdnCXAM2PuXmZPPzgwA:9 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-ORIG-GUID: WumQusyxiA4KpdAIS3QQSZtWpruOjHHg
X-Proofpoint-GUID: WumQusyxiA4KpdAIS3QQSZtWpruOjHHg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MiBTYWx0ZWRfX8CUD97kjmLQp
 h/wPR1+uVjR2fHE5/JuGLItmXLo8WadHJCtB4z9MZo9k2qAjEQBT2Bc/SjHfTCkx+xNhC5/i0Ut
 hMExW0KuKdD8EBUar8KExkfSiQPodoz2BetiuGhR7MNipIIoxxkmtZpauBHuQJK/OeZ6yU+aw+n
 N3T6Xu99shG9H/CuDDExiXj0HLL6H2sUMIt9wvpcqpsI3D7LP4F99aNpJVYPZl6ruo4ubrs02Gr
 uNr7CkY3qVlykDprgU2HlHtur1NwKinBmmiAK2hJ80433hYA2P9aDs50zLNHDV3pMC504B540Nr
 nIvHigzEdmyR4wtVWYGc0UHMyDSrMmPqLNsMOWn3lgpFkV1GOIh1cVf4S8I36BcyLr2KKh975VQ
 hJsEMpKjMQ7XWk1TwhQmZaj7jTCxZ+BJJ9IP1w1j/fRu7F9Hc1w+rOyu9N6+hfX6DKepsZps2l/
 t1eyJxtyNCTJWOueVCg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150062

On 12/15/26 3:01 PM, Dmitry Baryshkov wrote:
> The navigation mezzanine on Qualcomm RB3 has an OV7251 tracking camera,
> connected to CCI I2C bus 1 and to CSIPHY3 with a single data lane.
> Commit 80b47f14d543 ("arm64: dts: qcom:
> sdm845-db845c-navigation-mezzanine: remove disabled ov7251 camera") has
> dropped the description for the camera because it wasn't complete (it
> lacked CSIPHY connection).
> 
> Describe the camera and its link to CSIPHY3.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

[...]


> +	camera@60 {
> +		compatible = "ovti,ov7251";
> +		reg = <0x60>;
> +
> +		/* CAM3_RST_N */

You're missing a pinmux/cfg state config for it, which you can
name that way and drop the comment

Konrad
