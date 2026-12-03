Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308453;
	b=UP5qqAALJ7r+Fo97Yu0fgAvnH2ogzVoJaGdvkx45bI5hxonKNfKSzWPZE4AHZFvU8ZsR
	 OtYl7cox4vLVLFtCnCv+nzOk3VQzjl1npWDXtrEpUTjT1eJCXjmc02QVkEGZAe7+IdjIe
	 La8UrDQZFpNPUJpGM7yTVCLYeN5TuEdJy6au3WKQT+7+OfJ1xFo3zYzdB2n846/sKPby4
	 lp0k1HFTQ5quNTCaIZitoQPRuyt5dN7N7lLJ6BwuDvBO8aqFV7Sjkh7V32JYeTL/DKqY+
	 EmJ+HBjdigIial4f/JuXwkbOhaoagyijbyahi0WJLF/0Lmxg5MskRI+XRqpBZQYBGEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308453;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uepZO9qhq4m7oHBlerZAg+mUA6x2kV7LS68XhZhS2pk=;
	b=ZXUgRr5YdKkuDu6DiEQj4hAuYwqyFeFL6x7zuywJe9Qz3zcxt4VEPxRquzSJqJVkdc7S
	 N8HXOvryKzpvkkDEbDhI7IjytMOGmYtNhUaR/W+/q4y/58L4C8POHamMivzJImmlLFM28
	 e7KL5ExN1VcA1KKjp0KiSEmHvoUt/P0oYfhgd/QAr3yDGfgUH/umEpPBvOwWbeKtyfU7t
	 5z5ZE1pKm4/ndJsusOSsnl/fNDwpQ35duc96JJPS5T09beGpRzPC1zaWBTrVwHMTsA4jb
	 u/Uw8VH+X/7XNS6aBTwDdzFiJ+GdCdJp5xaoMdmpyVup2soqyoDALNtNbvPyuCmdBlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jglHm0Ut;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P5xSGOHg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12DF8606A322
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 14:34:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12DF8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jglHm0Ut;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P5xSGOHg
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EYBrG3906428
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 14:34:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=uepZO9qhq4m7oHBlerZAg+mU
	A6x2kV7LS68XhZhS2pk=; b=jglHm0UtPBr6JP8fAtA3oXKfay9y4aRVq6B3QpdV
	OeM8cQfSUgr0oinq4eDQkXi6HY7Jrmzc1cfoGRQ3QfAmbZ1i9QlHWjo5ym1lqH/r
	12pC/Bq/JShw8a+i98fuJMxBv+jYEkZVPRBpcw52r/m0eaMXVsRGPf+Zv4Qvo7px
	ne6EnnhNp9HiTjxPtCsAR2gYF/5ZtTE9dwmzfPF/rWVLqo/7gVjy+o044OQMxqaf
	E2eqIo8VgiDbDK13Q6J0kGLMexSsyU5JCMcau1g0BP7rTMyXS/lKn/acb7gTY+k/
	5dQNc5ulsJz5vPr6l+hR/B3yGVfwrmrny9Wd2dEwTRF9Ag==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb1y7ab35-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 14:34:10 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b501e92b97so145984957b3.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 06:34:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796308447; x=1796913247; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uepZO9qhq4m7oHBlerZAg+mUA6x2kV7LS68XhZhS2pk=;
        b=P5xSGOHgYz3asS2BV5puPrVOBT3xaIgzD+85jizJ0gktx5I2kSvkUZ8Zmo6+2JmXcK
         rHvVpknew35TbPux0aw++DQDVTmAWES07rI/vIsl5ooQHucXN5yRnnPo6rLgQyzbYXMk
         ZVYIzrAtZc1S4XrQqH4+rL7BEaikqoFa/pzmgN2kRT0lWj11P4AzVtl0P81YVY50HQ9g
         s4X5uh0SzeVYO1RDXq88tVBQ3/Y/g+gF9XfX365Ryjg8WxahHJXyYqIdG0yL7BoivawR
         2BwSsFOsTyEH+VgX66E1uaI1gucf3HJfu1oeEHT/Z7+2gvQR/HkWf3YRBOCJqVTq5JCy
         apLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796308447; x=1796913247;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uepZO9qhq4m7oHBlerZAg+mUA6x2kV7LS68XhZhS2pk=;
        b=cV25WNnZOs3P2e4Gg1m5Xe1WrBO75gWZgMy/4NgwgEJmsR8moOBP4pw99KwVXSurp6
         G1WDn/yJdFAUiXIPpJWOWmo+UVLhqD7Ym4cK41wmcJIJ3Sd0vDf3NNuGijPf0yCB380O
         t2CrMi7GSv4gpHs8vbxyLOyDQGQcZDUQdNGISGqnggF3V7tY0PrKthPzLBirobwsSrrD
         pj/vkK5RObp3JRacx7eHHOyUQED2TizthGUaZqXrXK1x7LHyIoW3qZKr6Z83dGfaRMF6
         Xp2kfzBED0EvGQgDpMa3zay3YM00zPdPRyKqtH0kBC6pJDe2SJ+0GeH2T/hi/CVIVzra
         HW0w==
X-Forwarded-Encrypted: i=1; AL+hErEtbJoukpIgy2zWiWQXSnj0zud6v879+cqWsYoxq6L5sGfANks2bPtRkITT/RQIcvOqfGAxTHyVjZLZ@vger.kernel.org
X-Gm-Message-State: APuU4Z99ky4qupeZ3nyXGeOIUVnKml031xGhYhqL/Ha7UBqGY8XxabtE
	fFkWge/1wRT0KtubQuJngSvejFzMOP2Q29LmqiWIm1uinRj5XPJQmKPW1SX/l1qIBTSfwEGTCLy
	LB0YKM+N/cfACYi7R4CeMfSinBmo2FMLvvVIh+ygJqSmjdq6UivkxVlewq3tiQIOr
X-Gm-Gg: AZFdTZd+hCo/dhYuyqXGg94ItAUvaBYLGbyESNHP6h7FDJAiYHQ27nbmERyVyuHMMnM
	jzsSV/7zyvb2PQ6xJyQ9J/UsXCq+8dPJuOwV5C4hIx+ExACLT8VBatWIPSqtd7jJaxVTZvQh6Pn
	jz6Pn7u0CUDyfOib8T4iYkN2MZOcXIn4+TW07yiGigYNDqRjzavh9SKQy8DXb+v/wt8SbWEd7w4
	zosyoHxPft7AN70PvHwB6/4UlAmrugXeB172aeVpTHQUjy3RD5wTehk0pb0dPK/2wfBTMO06Eyw
	kzfmKTLCsp/0HXDEbBzgB0hbcNwXu1VAE4CY4oQ7S+qpxEjJAIz5+0R4Z+cRb46Uo1YlxikzjzD
	/YEST75Nj9ZSPrqaD3AGOXI5npjj7d5J0DjTWK5m99eoCQyrWQu9cynrK3rhKxOA=
X-Received: by 2002:a05:690c:6e0b:b0:8b5:f6bc:d6f8 with SMTP id 00721157ae682-8b5f6bcd7a7mr9625917b3.51.1796308446627;
        Thu, 03 Dec 2026 06:34:06 -0800 (PST)
X-Received: by 2002:a05:690c:6e0b:b0:8b5:f6bc:d6f8 with SMTP id 00721157ae682-8b5f6bcd7a7mr9625817b3.51.1796308446057;
        Thu, 03 Dec 2026 06:34:06 -0800 (PST)
Received: from oss.qualcomm.com ([86.121.170.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b205443sm90101027f8f.39.2026.12.03.06.34.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:34:05 -0800 (PST)
Date: Thu, 3 Dec 2026 16:33:59 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Tyler Baker <tyler.baker@oss.qualcomm.com>
Subject: Re: [PATCH 6/6] clk: qcom: rpmh: add RPMh clocks for Seca
Message-ID: <tcdn7twf5oyoq6iee7nlra5caucvs3evdeh6hzsrjnmubb2yr7@e6khc4cq52ol>
References: <20261127-seca-clocks-v1-0-1781298e658b@oss.qualcomm.com>
 <20261127-seca-clocks-v1-6-1781298e658b@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127-seca-clocks-v1-6-1781298e658b@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfXyDNKjch6TZHe
 SCkb6iUXR0f+VL7okKYjmlCV5A5DqveCnSqB2mx3F6WqlDr7xOTOAqLep4E0KxxlnY4jZh/toKW
 mA8U2eF3qLgTBhuc4Xq0b9+IzE1dCetobOJ1spNHs/k75jqE7D7y+HxrgUKLwBm32/gg4qedNZ5
 FzT7qwig5itAGQUP6W/U11c9KtzLFpJjAMbFQ4W63Ip0+lcTXWQmK4tt5BrGf91IFRbm7Y+Tp0e
 75+5Ucb4DcMVjFeP6rEkuhml8FK85M8ylK4W9FxcF0YUkLE6Du48BSOEbr7o9M3e3HnOitzjYOi
 9PXB3Or7MS0O4Fl4KPITakiu5+55V37mMAlcmgm2wi/Xl+SzJc7BivZSwEasVAf/0uj1amG/Hwy
 DUUywpa5iTwvBGjJGaMNvYmoKtLynetREzTOYDN6xZT+l28h6aQI3JS3XiRBE6xh3+2u+5+gc/i
 SEoPJczTM9MmLbj1wXw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfX/Vo1cXzw8jXI
 izLvvOX0YwfRhHm0TaL0/QsLrEDE9s33/T8aY7f/o3FqmY7RgKqRTtsq7EqrvnCmRFqF6rMXfEM
 djj4HJC/obGMTDi1E6Gwx4yntWQUggg=
X-Proofpoint-ORIG-GUID: c28J1ioQYHQbGLdQNh95tVDzWSEQWxjW
X-Proofpoint-GUID: c28J1ioQYHQbGLdQNh95tVDzWSEQWxjW
X-Authority-Analysis: v=2.4 cv=a+elZkSF c=1 sm=1 tr=0 ts=6b117de2 cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=bG8cwxxhOAmPmBb1SQcX1Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=8J9WDd655L4JG9hY7V4A:9 a=CjuIK1q_8ugA:10
 a=kA6IBgd4cpdPkAWqgNAz:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 suspectscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030057

On 26-11-27 12:41:35, Bartosz Golaszewski wrote:
> Add the RPMh clocks present on the Qualcomm Seca SoC.
> 
> Co-developed-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
> Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
