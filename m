Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636881;
	b=DaSJ5bdro0tl7w3OjDL0TFbISiBvlZd3e/J12l/zJklZrfVkA+EGI05Dm1mFNP0m3yFk
	 +9zLETlADtv2i8dNyNdBccpvfmhthTMAkmDmZpgtwO/ik3Hbc9+j3bomx2Pn8shyJWHXJ
	 2F76BcHUPmF60bE1i/nAHWqe584YFnl8PWf5q4S7sJPrLmvImE1U6HvHxa+TgPvcBUYzB
	 t9i4BYCQtiUb4fpOiCrkx0ERf4tPCKsJ/2ZMYeSpgRWFT/TL5h2MZaja8zO7J/hdkYhPX
	 vC2T+aEV1ql2LZJe82RiG3atvanr03ousyo9O3XUUhf8eWioO0DMOqFqgTpgDQ0Isgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636881;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iFqzPnTckvCzFN/6FyPXHwGHVPYWDuX5jjl7c/yTriY=;
	b=Y+gUYNZ+qNW6xnqbVrB0QACQTOEh/wNAdnzTJkYcpvjllmgD+b8lDoTCwJzoQC7sU8zl
	 7vuiXy4nvPEUJM4yE9k+oeWe9345LXoP4GtF3YosB7qW6Qy8ahh8Yplfptd3xLgOLHCuw
	 Fh+BPZqq3VfqW3ClHSd+5vJva8GmNKNhFJG3R6ZQjEzaFkLVNmM1Isgs0+c8IJcoRkdjA
	 DQ0LGJqt2GYXNp7KnsLhTmeEXWPsfTE3gq0m/c5O+PTjadneE2Rwwkii9edWByzDqxaGm
	 a9Zj02XlX14eEFOdvbX4B46lQcmMdWD0LtynPcp8BAfSgpqK7fivUH3jlnocZAMsFzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="m5Z2wuB/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T3ifWONT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F0C9606A31F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 09:48:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F0C9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m5Z2wuB/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T3ifWONT
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B79alPE2764086
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 09:47:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iFqzPnTckvCzFN/6FyPXHwGHVPYWDuX5jjl7c/yTriY=; b=m5Z2wuB/PDmXYKPZ
	7wehl2K7ROT6gSkdCAXiFuuaiXVnw700jIagoxdl2IgwMx+sWKyhT8TNHJxRnrPj
	48NbBczORPTIXfmatqmkSK7uxLMka+ojBPozy4qpX7DM22e5ToJEEC8ZzXX7uhmU
	hb1qa65C0SQcKp1eLQyQoMHkm1+SQ9kc4M2ha8+rkBlO70w4mNJW7Hv/bf2L0SNB
	5joFhsngtIvpwkeCXMe8EQkxIAxb2DgmDzU/SDDM5ZOv5R1aKe7rUvG7/v2Gzh9E
	ps0SxiOShdX/1jLUjBTcvp20+o+wAYXU4rIvRYFfrkdIKBVARMZtJQcEDi6MahR3
	oFbmJg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtau818s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 09:47:59 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94993a54a73so70866985a.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 01:47:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796636879; x=1797241679; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iFqzPnTckvCzFN/6FyPXHwGHVPYWDuX5jjl7c/yTriY=;
        b=T3ifWONT+VXHepFvQ8Jr5wBUw5BygIHnBbRJJspbuqn689nwmGyOmnNdXsKVblDFIy
         MNi//OT8t2lk/x8rvtN6XZEP3LdiNDUhYH8HAgjBZ+j4bxCPK3xU1QhAl4NgUi8wzqz2
         IfuSOeRoVMX4DEfX5nwzIr/BUa8PVnWOrZMQ+pKO8QQNDDNI4YbWvtvegsXN3+Py2+qo
         IEvl6iM5esaj8eHCbdFJQrKzg+iOboPZ8c5JxxWXgEF5i6rjvKz4dBMieY4YotC80pqn
         9Wv9cBkj7/uthWYi57C1VP5S54UFS5sxNfWsF4nF0jo27gGFYS30WYhFB5Z6kFZF8Vr+
         +hdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796636879; x=1797241679;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iFqzPnTckvCzFN/6FyPXHwGHVPYWDuX5jjl7c/yTriY=;
        b=P5hjKahg2GiKBrkYiiyBtKOdQPlKnZAZKkEQfHu+H52kToUFeamOCOuRembI23TSE1
         M3D7vcy+AlEH7K/BwDkav5zLRpOmMt7mCdcPQAZNlyYABQTN80G/Fu/PqTuq9rTmUQnC
         CXI3wdzbcWE9WSJi7Fsv8fuTIfteLbLvSuOKDtyrQ+NvySq3ut8uErMUSOqfQrx8ivGQ
         TZHxN6LedLdU+lDOtNdQrsA+jDLAqZaIURZgba29KQYfDvCs76fDpjAeQnenCgSMxSEX
         Jr11GWxorI0Ed0G4WTrBtQtmAmuFmlHwXFqVWXtWMRNPy3zQyBiygHRb2XHQZjlkYLRu
         denA==
X-Forwarded-Encrypted: i=1; AL+hErHm1CSyAtp6h66M5orrbRQ7G/aEPWfZS8UQJnoNUI+0r+tM9WSdPKiRmUFZ/mAc9ySqO1Ef+oE2br32@vger.kernel.org
X-Gm-Message-State: APuU4Z/bXugXWKktKHTrpWYyrrw4iy/SjHWQ6t7iWB/8M05Kg+i5oBS0
	KyXmMdOsv9+rtC49STLaPy7AVSh55jhZtSD4ZJ/z22NK9baO0StGLS4nGDhCPZSk6J+1rzTi6WF
	uPlHmCVAIy1E8JXXfKKqFyyhE/IniIZb3PEGQUe7cRKV2cWjc5FerLnU1bD/kkWQr
X-Gm-Gg: AZFdTZeeS/jeRDKexqjS1NuOTQ4rj8Y4ckUoBO8IFGg5tRThbwGvw/WUtBw+FrX9buy
	9riHQJ1uZKiQFAcm4qrMg4Nl5VIdoDEZgb9e1XIydWXqmU03nghYXCUHaf4mUkRnlx8f8+0v84d
	siziUaH44qDn3Yu8UKGc0RfzKWjXz5X6SbVBY7odN5+gnmpvhdWcGOUcr+OER82AZheZVDuRtP3
	J0ZDnsdB9IU52HbdtRnZgz4HV56vv3ezJYEhmWsE1+jH1VIwt8vbtPM2dY7XRToF69zjC9y/zu6
	L9wcjlgLcEmE2YxOdrhmT4PwLGrTgWD0EuNMo4jnEexyRadbVHTwvqYTjoOH28d15HjThEa+tGl
	GRekbpyFaQmAnU2Wo42jRcE9rcI04p2UIzEAaJnPukAjcjf1G9FYrg1opyMavdt0QJWKtnw==
X-Received: by 2002:ac8:428a:0:b0:54b:5752:cd94 with SMTP id d75a77b69052e-55e4649b92amr115261981cf.4.1796636878846;
        Mon, 07 Dec 2026 01:47:58 -0800 (PST)
X-Received: by 2002:ac8:428a:0:b0:54b:5752:cd94 with SMTP id d75a77b69052e-55e4649b92amr115261751cf.4.1796636878417;
        Mon, 07 Dec 2026 01:47:58 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b684145sm407138766b.64.2026.12.07.01.47.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 01:47:57 -0800 (PST)
Message-ID: <20538cac-3176-4565-aeb7-d192a0bba5a9@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 10:47:54 +0100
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
Subject: Re: [PATCH v4 2/3] remoteproc: qcom_q6v5_mss: Publish socinfo for
 Pixel modems
To: david@ixit.cz, Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Miro Mraz <mraz.miro@seznam.cz>
Cc: Richard Acayan <mailingradian@gmail.com>, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261203-modemsmem-v4-0-49279fa61909@ixit.cz>
 <20261203-modemsmem-v4-2-49279fa61909@ixit.cz>
 <eda7ad25-9679-4833-aecf-af7ebb75b04a@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <eda7ad25-9679-4833-aecf-af7ebb75b04a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyOCBTYWx0ZWRfX5+3CrsAq/+Cu
 GgxXVE82iInEtife85ptgYSaXnbX6bFVZWhJk7csp1hVYdac7kG5JVrLiS0LfmUNKSEjSL2OEte
 8q5JiHEWUBauRbqHXejCsRGYYm/act4=
X-Proofpoint-ORIG-GUID: VwB7bgbVrmrmiN9D-qx49iA2qVnvtk23
X-Proofpoint-GUID: VwB7bgbVrmrmiN9D-qx49iA2qVnvtk23
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b1680cf cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=rTznA8Z9N9hAOBmjs0sA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyOCBTYWx0ZWRfX5LeHqmzPLhgN
 d7X65wt8qlzwKHGfhqTB74eEyi5XtoBz+YoSCwH1MlhZKnGeP6I61ZnH4YNuVkwKXrRrUOWBYLQ
 hnXHMywErs7hFpe6i7ExzaR7yHMn4o0HJJlPxkyscNpOBmQATzZIaYTiIKtjZpAaa8bAgT8y2fm
 lHsm1dZgzKtbl5qm8RYDmKwH0uiPSTPp+EXPQJCQR7qpHDVuuyP0tX7q7GitYY2ixUrixaHn4uQ
 LJA7Mubmlkhc0Lnir0S1YWCIY2mued86J2OkVgtucbiNdwP39QPx2YyakqEtEH6S5JekdvYWSWx
 VEOQsWMKdqxeS/f2oFt9YUk3OStqcbZSchjtxW72RdkyXNX3RtV9RcdnE2gQJWmJHB9ptT87vZY
 BnXE8L/qTVCdUmIQYjggJOBKn+ju6FEr2waPwaJYlg4tXljFLh+PJJEgV8+7V02lskMnObmwRKy
 ropOq86RpxJ2+onmxtA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070028

On 12/7/26 10:44 AM, Konrad Dybcio wrote:
> On 12/3/26 8:53 PM, David Heidelberg via B4 Relay wrote:
>> From: David Heidelberg <david@ixit.cz>
>>
>> The modem firmware on Google Pixel boards (Pixel 3 through Pixel 5a)
>> reads the SoC platform type, subtype and revision from the first
>> vendor-reserved SMEM item (item 134) when it boots, and refuses to
>> come up unless the application processor has filled it in.
> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

We may use a wmb() after the copy

Konrad
