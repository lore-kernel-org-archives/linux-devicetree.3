Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347409;
	b=FShm7BHYbWC/acpOcEFQRWMgnccWOLXXvsIVrwUlT6Dr3YpD2J5I2DavYviM+KDCpIp2
	 MTGNNFqP3m3you49Jy5N5lygoHiFk0ewNOQaV8v4etGv1swBfqceL6Etrr28SRIHsIyNp
	 iaC9ybgmzig5zgUJs9Fy7tjFj28vZMkVr9NQ2/R6ew8t6gm593Q2q6olAxumO90KB2nN6
	 1bSGw63gS10WOjL/uezRiCU9bEbZ3ooE1x4o5GwF2FIV2SWOXFEhWj/r4OtShowiid3w8
	 U3h8RLh7+IbSKgUGARev0em+k+G2ltLD/qFqohp0EqrLOAv1mEZCz6STbriOXnwOJxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347409;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=d1JPFpOFg2FuifGrhssBJjkFRIQujX5Vlx5tazhw8bk=;
	b=K6L5ysQOYXIwIxj9diriJf6nTjLdzpknDcMjVbKRAW0Uz24x3AdRDges9utd4NhyEJdp
	 1UiHseApl5XhieF3UAF2/Va80RzyFWfY9ZivkOrn1B6vKTGZhXylYcYZ+z9Q3ncAiwj9I
	 m4ro2r4CnN270O7Fj1weBYJWauiMiCDGOegmRtdhFUCifnRqVIHiwrSQF9Hl0oyu/OFYr
	 P8vKeSabKq1vLrM2Jbg0KoarX71pIOGB9FeNNsNX33rSBaFHM5JAgm7BeSklSBexjoVVJ
	 WJFR8FH0TwGjKsSdVlKgihNE2rjwXNfaYrOVZbL7znGLBkaBK2M0slXusHt5FIiEutw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BvYkl02w;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fqOMJkEc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 271B9606A329
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:10:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 271B9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BvYkl02w;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fqOMJkEc
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD16ef3191592
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:10:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	d1JPFpOFg2FuifGrhssBJjkFRIQujX5Vlx5tazhw8bk=; b=BvYkl02wFA8PJX5v
	3nUJB3UEhxQRlmUgHPMAeY29FdrFqjldDzmrCLJVNrwHc96rP8Yyy+zCslcMI+Fg
	Gg32Ap55Nw+YJbbC9jWc4a7dPgSGeZZIX8iNyNrv5bj0BH8rfyxxDxZ+2udRtJBY
	UIzoeCaP2HlwEsxDTUn3tyXsBO1jHIRAslAcKvnBtdkeaB3+FrCBakcKvaP4EMx/
	MXtdYNAILXYB+Zs0eYXI2Pwr5+nIME7O5BC6q0B0ZZ1fKqU6iR/PgE271rPXnsU9
	nYgF2r1LXtDICpTxF3aAMb3cnoMhEA2xBTBABxBQ+NRrLYlEg3ooKEWBxdx6uxfh
	PL+7uw==
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e211s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:10:07 +0000 (GMT)
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71d11f57edcso57682eaf.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:10:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347406; x=1797952206; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d1JPFpOFg2FuifGrhssBJjkFRIQujX5Vlx5tazhw8bk=;
        b=fqOMJkEcqRA2twVNKh5pj8cQWjPyCeIojYF+4QyWBU4XSFJi3Xv8MFIYavkDys/2V7
         ZHZaIlQeHoJz1O7PZn6OW4/AVW6vWXzFXRXJpSNlx6f0pJNxnm6hR4OffNszpQZ7T+MP
         XL1rzXlDNF+1DMt9118RqigAoAulWXTbhscadY+qIo2uhN0vwM6k+Uk7FA9fn+ptP+wF
         lx9M0JPk63T4OK0wstLJbEMxZ0qtpd8rNVpyAT6TermtNvIfEbkNZA9iTnFihHKpMGd4
         ybxKOOignUizVSphPQDeGoLmoa+w5Gb/jOyCZU2QpkIbt89hCRMdpPcI8Km01QRsYkDV
         KrUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347406; x=1797952206;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d1JPFpOFg2FuifGrhssBJjkFRIQujX5Vlx5tazhw8bk=;
        b=HJ3fj3sqT3G7+Uck1Sx6nv/wZaOlQAVkus3XH+6q2Uzr1QXaN9VOpjIiqPW2fU/uTv
         dt6V3zY5s+ye20zTL5eKPRjIWf8AHXiAWB5+jIPw3lC3RjAmHvv4pBU4Nbm/aINqM37F
         xxXN84sKIREX7DQoZeZeDLeVWQepGTnS1kIAz/DNhYXE8Ppf2+kH6XJ+g8EFupp93weA
         x1gTnn24MFwrdvQiGGCerySz6eD1pKTE2hMN8gss2Boets64+SzmSAEL2qAwnUHPlto4
         TjCyWJuP2Z8HVvV578EUlGEt4Hd7VMs4DicoxETv+7yS9HNWUqW7lNo7km3a1kG8LwKz
         BiZQ==
X-Forwarded-Encrypted: i=1; AL+hErEl150/pwiJ61WLR5SNGQEbW5Ssll+V7IkJUzQkksx9fSNjOBuUjYrTq4nVp7nU4ck/RBjdj3DmCFBP@vger.kernel.org
X-Gm-Message-State: AB4q+uGjuUfdda4epZT/0XCFTAVBm8NdqxYzopk2eO4fw7oM+7IJxblq
	Qk403wM1+ZO7hURRJmnTwqL5tVzC0CeL+veNsUgvjQ4AA3/2bkSf7IUv+BmITQHmFhpa3IWJeyl
	iQWR9CEZ8vXqBLjqKDZxpBC20tI+S4oy+2TGPypLJ2xnOYswyt9VqPJWkLHwQZ8vp
X-Gm-Gg: AZFdTZccE+uhMnUqWGOflq/FhVcMPnVcm9okQJkG6jX/Cc+R5Ae1+1kQR3qCOSXkVFa
	ajLWh7fgwe9SjlXqkz+2bmMVc/igzdpVwEo+xSiGE3GgdWLwCc5VD5jd8LM1q3wkoIMVLDfzlji
	TJyF9AYT7p50g2aayhOVVr6GJpw+dPqMgt/jLfKrYPjmIwPa/tTgacITsvf27zWuI+3nQtoMHcR
	Fl39yTklhCr7e9CxqHT8YiyhfPQMxMLzZ3A+PbNlDKRZxNGNkjLVqvTSBWwA8dFhwTErLkJyIzj
	TFKUCisRvnr0y/69+RQup8iV3SFk2OCdsrlk4/6mS82zWw6qeoaaHuhpaVUQy9JEKGwpWiNavUT
	oZblt/MYSXWlIbLQMKGSBMDgnW36LaekWhIgk4i2WL9Q/dlQvdsT5a2kpvkunb2DDTxgXTnI=
X-Received: by 2002:a05:6820:f1b9:b0:71e:322:a632 with SMTP id 006d021491bc7-71e0322b5cemr1087061eaf.2.1797347406524;
        Tue, 15 Dec 2026 07:10:06 -0800 (PST)
X-Received: by 2002:a05:6820:f1b9:b0:71e:322:a632 with SMTP id 006d021491bc7-71e0322b5cemr1086981eaf.2.1797347406048;
        Tue, 15 Dec 2026 07:10:06 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657892c4csm71293266b.60.2026.12.15.07.10.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:10:05 -0800 (PST)
Message-ID: <8d4f0df7-6173-4b44-abea-9ae7f5992bf8@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:10:00 +0100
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
Subject: Re: [PATCH v2 17/17] arm64: dts: qcom: maili-mtp: Enable GPU
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-17-25da554ab8bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-17-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX/Kh+SERODvf+
 /rvq5rfPWjSxXmo2Wt5YKBIUGuSQjczWUjVpBHrbLquWBseIxaJhAGZJSZ1paU66B2A4YtlIDaX
 7WeN3SBMRMyPUNGiTgNDiC4NyTXZE3c=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b21584f cx=c_pps
 a=lkkFf9KBb43tY3aOjL++dA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=LSAq4bDrDtTXHLkA6dQA:9 a=QEXdDO2ut3YA:10
 a=k4UEASGLJojhI9HsvVT1:22
X-Proofpoint-ORIG-GUID: rRhoLjmG8XIo4x6poVVPdSV9ZQyQAe1L
X-Proofpoint-GUID: rRhoLjmG8XIo4x6poVVPdSV9ZQyQAe1L
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX0N/F4IJbz65C
 9GjznNbjK2+LxYi0sj+6GkHB/3Eei6Nno9aRWvtPZiPjNNcY24U63cH9Hr2aorxjNKbFcTLqX1x
 6as62dfpU99fuHKUw7uD+cOGjyRSh3SqS8YRmO40WHEbtkXz1K+7oUXrsfgQYOEXIacqvnrGhse
 AIHGpuTkymRYCfWI9oQWAk/gNrLeCKSKimV05F454AvzTLU/zwXSJbPCREwh25rrXGc4NLof+9/
 HPadhWGSl/7Ifa2nSBYLKYaPrHXupjqayw7OiWyRIYYmoOHXJn6YCoIeYzLlqzcYC4Qb5uhcAzA
 Q5epZypofGY31yWv2BBOC3LIClEyuS7pQrIxcTofVjVrzOPwRPS6VlHVQw9PCmQPeZbSFh8+fKd
 oBWhYd5S9rSo7LbE6PdK9z4OpcY+N9dUW6ovn2hdiDGBe9ATteLzsxOM1+Bj6h/h1kBG/qUSLa7
 AfT8GMLZwV1f0YBYu5Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150060

On 12/15/26 2:30 PM, Akhil P Oommen wrote:
> From: Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>
> 
> Add the secure firmware name property and enable GPU support on
> Maili MTP device.
> 
> Signed-off-by: Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
