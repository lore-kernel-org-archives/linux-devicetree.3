Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504258;
	b=rVXmch/cwDJWsK1PGacMM0RTf8Fb5D4ry0RWrIXEB80Ekwgq2PCU4cgVPMC/aI4G28TP
	 HyKBU9uSSjx8wT33XiQkoO85sDO3DMUiHz2JRTM31dyANYd96TStx+eX/9iYcu8qjYMS2
	 ZukQeeMJlYYpQ4ekRESN0VzHFhLafEe8JlWqSb9X3BZCduMOdqw7p9Z6U7IPSaK/3n9s8
	 hsNJMnETSdaTcNcRC2Fi9MRcCLVKzu3o4Y/bpK9GBYDF0qcJLevdqENV1gzEok4jrUoH4
	 5A1Ci7E+D6Vzl8GDT8ptVdIVKgnJ3qrjo+3GGYj3GifvnRuR6lSvUuPWoseqeUlGfjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504258;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IwmPumR2Z7T+GxdTFNv+jglE0qRYnzPBHJnIwTZ02q4=;
	b=yPHmcuXFqtJDz0CyxvJGa1QlMN2e/23DeAS/Pgr7mYNDdGWXb3XzUwqn6ySIJ1s8UGBe
	 FhXxdxqlCb7NIfjc7sb7hgV0z+GbphVw2IMMkpRHNoEgx9ybyvmSrNAWJ7rZ3AgtAOUt2
	 XsyY3QBO/FKL/4oF7I4xThaK6hdysFHDDyicqoImcDgST4LFEbrKkPe3mjpAd3QvY4lKW
	 7klkiiCd7+5U00v2snhd27o7oTkh4w615396GJ1+Kjeq26kjyd/SnUcFr5t0LBfz34HoR
	 drn53NcGJoB5tgeqMBsGftWh2Du84aPOvzXKzfoUOREvCM9DjLLvgsT4fG5CQbKUZng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="AZFPt/Sc";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PXuEAw7o;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDD35606A32E
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:44:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDD35606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AZFPt/Sc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PXuEAw7o
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH9iTWA3860036
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:44:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IwmPumR2Z7T+GxdTFNv+jglE0qRYnzPBHJnIwTZ02q4=; b=AZFPt/ScxMaDfuaT
	wgdjfEzbNibIBQtHu0VJUAbLiq7m4oCfpqw7/EqT45dH7jXxhgVmQ+tCBTMCZ7do
	l1q8XbGByUbnviqieQ4sxnduARa6vJa3/O+Gs6sPrgbh2oeYIdXPpV0tsDWkmovF
	2ppeh/+VhlxoonqfSnbMPdMpLAgX4/WYxExQ6HGF6TTJe1PsqUEmBWcKH0Ix7I1f
	SGQw5R5ZNcbw8QtOrl8QNQXwKtDUsZnD8Asvzr47rHS0Ilkvm9oLPbPwtxRXjVz6
	ORqZWFfhjvPt9mDE4fkskpGHPfKFmVN0EgADSoWcRJGVQjbN4h3pa9VHgvE5Mqbv
	ZX9+gw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdce88dn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:44:16 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-550b1b21674so1460311cf.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 02:44:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797504256; x=1798109056; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IwmPumR2Z7T+GxdTFNv+jglE0qRYnzPBHJnIwTZ02q4=;
        b=PXuEAw7oKryjBbBoukjivozW7In9lDHa2JkB65GstsVYwbrTAZhn7uLvR1CvJiv84Y
         cpTgfO/kFkX8Iad/7+hmJEw+9KvxWrm3XrN6X6YGXhxOc3cIFCf/a4Dwsqa/hkT9LPhg
         O+Vj0DCoychwcrcUZzU5gXM8BcU35nTlHhHYgy1KIr7mKCJa9/l5zb3cpd8lCeu8rX7+
         GWvQvd3DvxF23xl4wUTgzUptHBrZKEfWL6yf27gAJXUYenhe+ZAZJF2e3NMIVu/18gNF
         kT30fatFUKNjlNw7zXEt3wZC6JfC47/Sntnfjw7fDA7+DmkA2TfbO34ptNzHJxR2+SSh
         21qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504256; x=1798109056;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IwmPumR2Z7T+GxdTFNv+jglE0qRYnzPBHJnIwTZ02q4=;
        b=J/P9kkF3gJ8hk340CPAVgQY3DAWnX05TZwf3mxQ4mjXsVae06jNhsttp5RVoU3npMc
         5zJJ5ohq3SKMTScC7VuIv0MGVAiHMtEX4ZpJuTgrMxSwAHuzZTMtx46p5q0G2h6u87+4
         LEOmWpxJ4N7CH/WFOclNwVelwLV/2o1WB4atuiKU+qOJEpM+v+AeVwK0V2OygMlAzOvD
         wboVbkbc+6RBWCwlEktX5YHIoX5+7XqF3FM3OIbc1f6dZu6h0D2EVbwv3zXFfQWZrmZP
         vhAF9La01fd2pwf0NarUV42j9qkWs+PaYlH0ahfdyFjmJXBLcWMRl37X3Yis970qhRF3
         jyHw==
X-Forwarded-Encrypted: i=1; AL+hErErZKiE2rmYQ1DFXx9H9P74ECXxmEzYj+Pq6zcOwyIvbyzROaUYQkv/UMdkH86vRGuiFodsSEbEPA4H@vger.kernel.org
X-Gm-Message-State: AB4q+uF12VXhyn++ky/zQD0BfovwWcFFygzWdTCE1QlkkkTmxlJZwozk
	aFQQ5461yCdAsFZvUO6v3nqXJA+JIYHpoEDVa7fFNp6jwz48Dcr9AxjzWSzR2O+2ZstEz9XHIzB
	yL69XWAxEGoKXlOWQ8aY2r+MiJJBU32nQS4IKD/trstZeUepZUdH85DOxFv7M8oYgdm2gjOPs
X-Gm-Gg: AZFdTZdz+l4n/ouCmb3d6B4jB5pLjTFPYnUz20QqvzW20Dw+8mAWgBLS7yNQuEmoHgS
	oUgFPOmXU2xJQFeAoUU70nMQFL+2Q+wlhoaBebZdotYqvj+8AXOgd1L0w4P6W/mK/utt106pJsL
	jW5MTK9e22oO+19DfIAJi3WpWt36u7zprbARiGoxYMBvuyLjYM1lnk7VEcT5vdMvQhY0ubrdHV1
	iHyp3cBI4CgEIMRgHGxvkg32ZcVV1HYc3q9ie073yPKOS62Vo2pOfbto5f96p+I4I0o4IKsPmLn
	ofRoTEBFHmjNQ7b6xfKUkK9I8jm51nn3T9t+I3fKjeHdX9ZVqP5JTzRsMquCjEDwzj0HBee3ANU
	k6qz13uaXo8F/eV1PolJnfBmDNmGPYWl8jJXE7T9ZEZEgHP1AgIsaPCU0hLpxDcjLs/b6kw08CI
	UcqpVUqA==
X-Received: by 2002:a05:622a:4606:b0:55e:af8b:e726 with SMTP id d75a77b69052e-56050a55edfmr17737061cf.5.1797504256048;
        Thu, 17 Dec 2026 02:44:16 -0800 (PST)
X-Received: by 2002:a05:622a:4606:b0:55e:af8b:e726 with SMTP id d75a77b69052e-56050a55edfmr17736851cf.5.1797504255639;
        Thu, 17 Dec 2026 02:44:15 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650f89sm2672313a12.12.2026.12.17.02.44.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:44:14 -0800 (PST)
Message-ID: <c7b8278c-7923-4a9c-a3db-93197838803c@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:44:12 +0100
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
Subject: Re: [PATCH v4 02/10] arm64: dts: qcom: x1e80100: Add CAMSS block
 definition
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Lloyd Hazlett <lloyd.hazlett@gmail.com>,
        Liviu Nicoara <lnicoara@thinkoid.org>
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-2-dd77cb623734@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-hamoa_evk-v4-2-dd77cb623734@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b23bd00 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=KKAkSRfTAAAA:8 a=pGLkceISAAAA:8 a=KOsBq0R2AAAA:8 a=EUspDBNiAAAA:8
 a=JrPdWQzYIH35A3UKWxsA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
 a=cvBusfyB2V15izCimMoJ:22 a=p7IlednmDx7li90OXeev:22
X-Proofpoint-ORIG-GUID: EsMN76KQe1B2AyeFn40z87ZTa7QAmwrI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX8rzh4pj3CUfA
 NHuDIVsQJ5LZTPmko7o0yszG+olQRtSQpMq5KwQ8BkwLlTPxjHIoTaYkRC/TzGQNDsoKsaR2A3g
 0tNPTVlduoxQ8tW/dQnqzzTXx/ae+a4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX2rVyqbevN5C/
 WZXl5kSoxxMRSnfk4tgPU/bFw9OUCsx2nhoj9HM9FgxWqcXaHqat+GHnBpfiGYNM0XykEdp07Lr
 FrL5I3jJBkKhhzczKrWyj0BUvIM7VjQff0sEnmv5y1tR/rIIPOhfff9d+J1I57h0YfKpopJgyfP
 NVD2knv6xYeimtASO/at8xzhYhYnbeqB67bwpCJn/WHycvn4CEnEKTbN5AjyhlNf8rXEMyL4CYs
 +vdFb9otq0EXZarxW6EnW/dxOlD1AwBA/MANhq7e05fEOFyluMx5v5rFTgSMPd2pM5jJI51kEgC
 bAY6vcJlIvOfZrKK9soWxkUV4QyWUEOse29umi/T0yRswqf5eezqOvQLoSpPFMeJDKi9jAvEUbn
 h0lEMyyqY/tfSARYPKVRRCyTsNrU39V2Xf7EC5hzApxHcwnaKz6KvxE7c6IyefV8aTl4Aeh8jIH
 fsUuRID4uFz2Lv9rRzQ==
X-Proofpoint-GUID: EsMN76KQe1B2AyeFn40z87ZTa7QAmwrI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170042

On 12/8/26 11:23 AM, Wenmeng Liu wrote:
> From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> 
> Add dtsi to describe the x1e80100 CAMSS block
> 
> 4 x CSIPHY
> 3 x TPG
> 2 x CSID
> 2 x CSID Lite
> 2 x IFE
> 2 x IFE Lite
> 
> Tested-by: Lloyd Hazlett <lloyd.hazlett@gmail.com>
> Tested-by: Liviu Nicoara <lnicoara@thinkoid.org> # Dell XPS 13 9345
> Signed-off-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> [wenmeng: use RPMHPD_MX for csiphy4, which is in the MXA domain]
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---

Acked-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
