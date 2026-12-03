Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306866;
	b=M9GSOPzLxamq+48FrOr8ELv52FqJ5kD1FSu4sWbBi0rpW8pYb7SnMED/xbeI9iAtOFtF
	 kf1N6TJVPnqXtzJkAtAr0dVbIZoE3u2jwhiStwAn+kqAi9LnnfvXptNRyBglShzstHCT5
	 XCx5TFYh6RmXPmz45QKMRP2bntFX/KqM9bmS2Lv5/GbgbbcsARagSnOnwCskSYN1Y0n8b
	 ziwE32wiZj2af5m/CqjtueIWwbHy31gSsiHdw8yKsRrXnDO8KpufFJ/q0teGYGavsvIUH
	 Fuv6/RrEl2/8qWRBkxMY/z/WLjDJd0N6QL0YzUx80s1WHgPaPiLxpQ/4AKm1zWaG+5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306866;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=g4XdcG5kslrVK+CEOlcdtdNx5Tf3OioM1XD0TJd2v/Y=;
	b=SKZeoeLqhs9RrXZ/BvoEVIBF8ndKnE2Jwa5VCsp2Aa3qlg/t8xPnHMw3+Ia7J+A75LuZ
	 aZ1WSaAfBLU2gLucOPBnjOppgIJLqcuVvNG9nXOUrTlmnQIJETCijxJWroJjC506c+qkP
	 OrpZQ3EpvdXcJ3DpVwlu/Wwp9MvZZrnCArFXQhE/hRTkeKNTxZzoV8C2gYy9UgudxtD+L
	 XhrS1E1nMd3MptiFPc5RrbXmdVCjJAmYos72z1Sf5hJTwqhn4oMuWX4M4VdPlahPUk3NG
	 +gnUTrcy1+e9oRVv1b1rHFEYtACuH27LuVCdFAs3WZtkiA1W/SU5hrf3fyC5O0FuOoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="QYy/0wGL";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TvuvRNI2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CAC7606A335
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 14:07:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CAC7606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QYy/0wGL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TvuvRNI2
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DmNlM4187718
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 14:07:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	g4XdcG5kslrVK+CEOlcdtdNx5Tf3OioM1XD0TJd2v/Y=; b=QYy/0wGLhDBfVmQQ
	7KuMWVTv4PvVFBH6RW4SdTT9vcQQq7t/359ev5dHVq0AvX4Q6A6/7leLjwaC8b2P
	REaRoXvZh6hKw+qH4XwvwNOYivBHIxkab3nAnHJN2cikpq+W54vGYSWVO3lteK1b
	wiT4fZX1SSnO3v5tXAZqckFVPZHfwpbVR8ospupvHXgFrvbYcRSeHFA4Qu8yyaf3
	8GnsbFEae39D0aac6liLreatteXwCFiRQ9Y2uPjH5cD7BBuWPmhWTH4Zyvl1/fTW
	wFnLqetuTsyvwxcNEAZtC/oPXF3/dKcSmjeKd5uOEH6niHULGPIVxIuCB7/hn3Vj
	9dy9Zg==
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb5q5s6bb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 14:07:45 +0000 (GMT)
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-57170a16806so2447174b6e.2
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 06:07:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796306864; x=1796911664; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g4XdcG5kslrVK+CEOlcdtdNx5Tf3OioM1XD0TJd2v/Y=;
        b=TvuvRNI2vW0LdikhZnn/rXxfQ8v3sTGvuiVWK4PV39oJb54i6HnqhgMf/mN7gOwYVE
         yQ7cGmL34z5iDWYddTROP2qdOesv2tAbFlNuIL1o9QQp3p1DNSXo13rHPa94wfiawWT3
         ZJDqnXobs24+8jCy8/+uZi0vkPlEn13mqrg8Z/3l/dxffYhgm35LOnMc98Pm/7rO1N6G
         u2aB8lsjiRi/W/+xqiadDFgLa0011pv12Bhpz6AkbdV67Ux7UZwik7XEY0ME96FWoVE8
         +nkfud0zQnBcidLdQLmAcNbZnb4Cc6bQxo5Bg2BPE905WaFqYVJz23UPi4GPGTELOEDy
         ziQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306864; x=1796911664;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g4XdcG5kslrVK+CEOlcdtdNx5Tf3OioM1XD0TJd2v/Y=;
        b=LgsMeQVY630/nQlaROszjnCfg5o4J49XZyTgEi2A7OO4Z45RoefI/y+S7PdtdFTreD
         h/oih6D4t28SU0RSndMNPQssBbXqI3VZS+wUqQOjMXNEIWQ7ihKkV8/0fA/g+N/FUfB5
         L0f3Hl9hf4AjwvioRUGqotK3dtajBe8fPcTfpod0f+vQzCSdSlwNk9Nzp2+y94okX7Yb
         KyQFgB0CV1eV8QHumHJWxqEJBIXUoMQ42uDlNaBqAFP1i7MSVgRUpk0eKvNMXYMgifMh
         VPgFvYjWluRVjWPWxadW4wmFc8ns18fKYKTq4ZWE+KmqGtEGVnhPFX2/DSje6V3urm0s
         65kw==
X-Forwarded-Encrypted: i=1; AL+hErHk6PNY+2mqUUvn5CKJk0MKIReIpVCxkpt+ONEmafvHgayAguarUTpbp5BABlKkLyux4y0X7AI1SCyl@vger.kernel.org
X-Gm-Message-State: APuU4Z/Rs0yXO1BIRaL+983rsP24oKB5rMVLZypxsoJmFsShaAmNopN3
	FZAcUG2hD9qfTu2dagH7nK2LGBFF8nqoweRyDMIBGizJyA+uczyVKx0qYWvczZ/HV9VswNtyE8X
	xeuzaPldP9jTf8R2dgYtJyGXqoBEnFZ9cMf7H8p0BAdhQI2BgOTmhH6QqyzW+Js4P
X-Gm-Gg: AZFdTZdsQZ9VN9wpdC5bbG4amJ4CSFY77MRuqz40009EyxePbwO2YJwjvHdK5/gMW/Z
	ZNKEqt4qquQq7LgKusdC1GHUaiVj1Z+571NvO8/F+1SafBDYaAeVdUKPch9N6X7WCLBMe3jYjWL
	m1gCQfKyKkiLrsgUmyCQtI+cXaARLcV8Wa2SYdAn504jojB/zd9NKl7zWoHzYnVrZE+K/nfkxfd
	FfpCj+xa1evBD+OYpygSmS4F8+H5+pOuidJLG3LcElYFBb3G1Ih/Foe7Su7XVKhpSVM5f3PjoAp
	+60h5YmNk37gQhYXLRjlt4els4ZkpsZoMc4+ZW5koSD4kCi/771rDvW+D2N7FDth8rCoex/c3z9
	IEBpHNZtmuj9uWps0UbuU2o9UCQPSYaKuHvbFIkvoHK7pIP3LDVyAp94JScNjRIwSudyPeQ==
X-Received: by 2002:a05:6808:124a:b0:574:6f37:6720 with SMTP id 5614622812f47-57f0d13ea57mr2257642b6e.2.1796306864067;
        Thu, 03 Dec 2026 06:07:44 -0800 (PST)
X-Received: by 2002:a05:6808:124a:b0:574:6f37:6720 with SMTP id 5614622812f47-57f0d13ea57mr2257560b6e.2.1796306863395;
        Thu, 03 Dec 2026 06:07:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd0776edsm10994312e87.73.2026.12.03.06.07.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 06:07:42 -0800 (PST)
Message-ID: <a126e3f7-c9b6-4162-818b-57d065cf18c5@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 15:07:40 +0100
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
Subject: Re: [PATCH v9 03/11] arm64: dts: qcom: ipq5210: Introduce RDP504 NAND
 variant DT file
To: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261112-08-dts-v9-0-c34de4f78fbb@oss.qualcomm.com>
 <20261112-08-dts-v9-3-c34de4f78fbb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261112-08-dts-v9-3-c34de4f78fbb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: qMVnoM4daQ-EHZPTsrKeYiCGmCJw65LI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NiBTYWx0ZWRfX6iQdaKep1pRU
 qLnuqeix3pY+iXekXRyMl1Ybk6s4KzM+1dEKg3HLSakC5iTOBqYXRxPnzCfNUl9FokuXnY6/7U0
 Z6XoBvrcP3rUQbn+H7YTJseTsA0xi3xRGXNHAMZZI9gUY6eXRFFWftIJnagPvs1D3gFCGHAD3I5
 INFLmCTqqYbZfQfzO+py16jq5a/skobXT9AcOZ1Z4II4QzCPJPXvY/f7PzL8K6VedyuYiF+YOTD
 rb1ImroqIWvhH1bBvsRgvkY7+il+fJP+dTdqnDvh0ybTkL8XzYLt51bKcNvSTW8D/aq/zpr8Lkr
 AqoPpJegLBvO3j/zZyeHkcP0sZSL37fz7sZg1Z/LcoQMFyYFTtmltxeufeukpGKZvo8rG1MZsXJ
 NM58SvX8z7xldt1V5jC6O9hfudIA5xmGymcDGdyEjBUucR1AVKXjqTxdCb+y3yXu9dVz3EQW6mr
 CNRPM7owv+GpA11EwCg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NiBTYWx0ZWRfX/uwsmiedcyZ0
 vw7HdBwvlMvMxBwPycJkK/uVhiRj4An25X79F9mbUUalCzWccPv0GmuSPyCjGa6OquoIDz5gCRO
 d33+FOcoUjV4O5GgPkRi+SNuHflqyQI=
X-Proofpoint-ORIG-GUID: qMVnoM4daQ-EHZPTsrKeYiCGmCJw65LI
X-Authority-Analysis: v=2.4 cv=Sa5i5fRu c=1 sm=1 tr=0 ts=6b1177b1 cx=c_pps
 a=yymyAM/LQ7lj/HqAiIiKTw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=W3Df5E5sNX8DKAjKbO4A:9 a=QEXdDO2ut3YA:10
 a=efpaJB4zofY2dbm2aIRb:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 impostorscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030056

On 11/12/26 5:36 AM, Varadarajan Narayanan wrote:
> Add a DT file for the RDP504 NAND variant and include it in the Makefile.
> Enable QPIC NAND for the variant, and enable quad mode for it.
> 
> Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
