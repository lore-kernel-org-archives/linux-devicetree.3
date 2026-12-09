Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827987;
	b=EnJk+Y9YhOlDEwAlTqQOrU88xlm8xR1GgDzAw95SED7ADdJALkkLhd7T3W89no24iMZT
	 5/HUyVuvTmxzH2OcM+1ht02bReQDSYHoEwR+s1Spu3GjfPkW2diqpHY+8K2loRWIXg84d
	 jAH8I11LFAdfYoiKnHOVWCiB2fir2IwKFN74SkNFVrQoyk8jphuC44M3XbZXEdPlCxyEa
	 w+68tEudc30Shf0VwW+Roth4Th41x0oeRK347zFS8cyfPlsT+oIL8sMRVn23TBhmRz+4z
	 En0dJPeLEZ5qwUKvOssHHBHn4Sj8YE+LG/ipgX40aiz1WMRTfNPSVXRDlXQf7xDE1Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827987;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ikvIKE8IJRVNmr+gNIYB1c1rptkEb7T0heOtRqRseZQ=;
	b=Z0D0R9qHnnhOWELmjrnPB7OT0qmreS0dZYj02PWr9uWowd2dHliTeiNJS6Z1hJt8Kh7P
	 Q5d4l7H9sS5lz3WYDe/2y2lFyq8IWSi2mWVxJRdRRnMq2FdmBjYtC11Dj1BCNAQIMfLGl
	 +GtgLpr4GfbABee+V9t+OtMQFUJUoZDrgIRD6W92/bMT/1SBvCZYHxRIPGixe50optUqQ
	 1pBp+tf70XhBsEvyXXA8yrgpbKR1tDk+g28W41ciuvO1weccZMwxlBMHhwHOjTffRykaw
	 fsRSrgf1b1AwhewqKYCY9HqSrGxKCGn0qBG7BLLZnyBMzi2FepJBaLStPBq0I5jXSZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OYPzQs7G;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g7XrysON;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4722B606A6BF
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 14:53:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4722B606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OYPzQs7G;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g7XrysON
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9EMRTu045649
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 14:53:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ikvIKE8IJRVNmr+gNIYB1c1rptkEb7T0heOtRqRseZQ=; b=OYPzQs7GmHhzG1qU
	feBZlBFH8HQu5eaWiCHw8C/pUSmp0mnB2F1fEYi0f5ILnG4JNhluKiFdd3TM998e
	0urLFahKAyPNi0xyE8YjeRggSRnPlhFL/acLPjEn6kdBTHG631GTY4GWd26SUeAQ
	Pucn4EKUTjEuRg6ATufmhFMitMeU2Sji55fFe8lyIeuCP4MvNEflv1hX1IwDNkjC
	UQ68KjqI1lQdaMLvDq3tEQFh/BYX69knpvk2BRY36pTjIoRIujmZCEqqf7HQKbOM
	JsyxEkx0iUaCjbcI9QOb9CAUrbXd81ZGD7aty+cPLnwU2va6mlTSe1Dstqm5FIrN
	Ba7X/g==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pqg4vr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 14:53:06 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f04bdf4122so18930e0c.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 06:53:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796827985; x=1797432785; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ikvIKE8IJRVNmr+gNIYB1c1rptkEb7T0heOtRqRseZQ=;
        b=g7XrysONCd9DFAHli9H/bNofbCsXJs+fJSeu4Spbc+5IFkxLyOm0F3+naVoJRz13ee
         v+ixe+GZToLfQKNQFR4/vXmuQQejF+IdC0b0gcgZNrkJ2tBA61KrkoQxu27dDc2Ez4zr
         2BUaJv0sruPoOS+mB3eInLEUiuChTFFVD3ftJzuXjAVIrAeJlObFQ86qiKnpHh6peP1G
         HEuIRkTD0fM8ZFVdjLUg6iWBYMfYVP3zOePw+udmFXdLcwz/t4xPLiQiPtN73ihDDr7E
         9+B/p+wGvmDHb30YS6mlDcm+gIrhKY8GramhWI603P2bfVi5iuXE6JpTqR93x3o6APBp
         XEuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827985; x=1797432785;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ikvIKE8IJRVNmr+gNIYB1c1rptkEb7T0heOtRqRseZQ=;
        b=Mworhq4/N2BBdn5y/pAyEXujfGDmF5UDb8S7r1+ifCxITN/PqE5a3ciRPWfoDcCABH
         6GPZk58EtQcueqK7HT4h+Cn1DtcBgH4OBGWQRgO7DK+H58K8qHq5pdCSHT1yhE+lFup4
         4T+Dr4q2Yk343fFCLkx7H9x5pT5cFH+fgWJg1iSjVpkbYkbVwFdJhauGG8pr78e+5FXQ
         kanJO9/PvGstGJRZean6UpzvYtQQ5X1nm99hDKHa1pjqjNlSz8/NikidSCYu5rxHspON
         3I6b90OjcqH2ao6UqufU13TlSFIRU3czj3HBrS+K80Jt2rGK9Cmhv+NTQom+KSoLLT2+
         dZ8Q==
X-Forwarded-Encrypted: i=1; AL+hErHLgIhDKzfdekPkd2TJyR20XBY+FhmJBnl1dC/7SpImD4gStnOXQwpKuk5a86lxGVQo0NO/aiOdhAV5@vger.kernel.org
X-Gm-Message-State: AB4q+uGPwYx/rRzFVYcBq/T5LO7J5ZBFKx6jWuWXmhR4k8Mcte8fowYl
	k+KNPzFo5IRh4NreGSyx4O5zcOIgNNOvCFqCD1FEQC9KDfQdxXGVoTitQaKKVsHEbO8andOW7ED
	xHLy03rDM8YMyuarR2vCXLqW15RQub9Adb8TwreyOQOffyPo07BFsIU8OsPXG4MZF
X-Gm-Gg: AZFdTZfaf1MKb+CzOgK4zmOZcxmIyeIlY4zUQ6IGIHVJpnULAktQfx3I4Bjwgd+CLHR
	KRVtLA53N5TctYzx8deBiRdDBm3yStmIE77n8UKuEJUqb2xYzK/fNEJQ05i811Wpz4SGVy0FpBR
	0dfKtqQtJrmfHWjxKAtyiqcuyT6hwWPhPTDc8MvkUCZ4qfvZYYQ3tLPswVji4f6VGMxxrCQE6Qm
	DFKjDsVXd4IZGg2YsAQRj5X25pXYS46jVLQbQPECVAqsk5EMtFwR6SJuyoFBYU1581q0Pl9K2c2
	Gh3CwvOyJOiDvDBi3KN8xGvXJiYoPhct7nqMSdVpKBnLf4PskGpnQQGQLIsre0Y1K57AeC1hvkJ
	wHITKnL6u5ZX82ge/oqmTZhoqlc0iF9CSgmAXjBt0lU8tdpar6sXRsTateFOK6fyr1cIQnQ==
X-Received: by 2002:a05:6122:3b16:b0:5e9:397d:b197 with SMTP id 71dfb90a1353d-5f056693277mr663141e0c.3.1796827985409;
        Wed, 09 Dec 2026 06:53:05 -0800 (PST)
X-Received: by 2002:a05:6122:3b16:b0:5e9:397d:b197 with SMTP id 71dfb90a1353d-5f056693277mr663113e0c.3.1796827984998;
        Wed, 09 Dec 2026 06:53:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c559798102csm87064766b.3.2026.12.09.06.53.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:53:04 -0800 (PST)
Message-ID: <1adc096d-9735-4929-a3b2-90929e8f9bc1@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:53:00 +0100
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
Subject: Re: [PATCH v4 5/5] arm64: dts: qcom: sm7225-fairphone-fp4: Add
 battery temperature node
To: Luca Weiss <luca.weiss@fairphone.com>,
        Jonathan Cameron
 <jic23@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
        Andy Shevchenko <andy@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Laxman Dewangan <ldewangan@nvidia.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Hans de Goede <hansg@kernel.org>, Jens Reidel <adrian@mainlining.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Val Packett <val@packett.cool>,
        Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-iio@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261117-bat-temp-adc-v4-0-14d5d309ebfa@fairphone.com>
 <20261117-bat-temp-adc-v4-5-14d5d309ebfa@fairphone.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261117-bat-temp-adc-v4-5-14d5d309ebfa@fairphone.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=N+68hG9B c=1 sm=1 tr=0 ts=6b196b52 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=SXzkmgPmAAAA:8 a=6H0WHjuAAAAA:8 a=EUspDBNiAAAA:8 a=n0UiGyqFXKWOzHnssRgA:9
 a=QEXdDO2ut3YA:10 a=vmgOmaN-Xu0dpDh8OwbV:22 a=EWLf6cg6Bh5aS0AxDgDu:22
 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-GUID: 8b3chvFG5bJbhDVWdCTYPUHgXAGkgEAq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX5kjjYrFQhSO5
 w8R/EOn7qESbpbEJw0tobSEWPL11gLB+GvPQsvg7lIk9vJGqjj2BMss1pJJuAcNglbQhRWBLmm+
 RVMrr2ekiSPl+X8CsbqoGzYvvvWb58A=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX/I51emubX5tN
 bRe+KP/wV7YIBbxx14jqe7fxyc+XckCftvf3hRLQqgyd6RVoHvUDQgccFRzP5pMZ0i7ND7yEMpw
 vOKN71Qi2ACVm5L9c/CHvTfd+Qz2PBw6yP57uFn8BpVS80NNrd1ddi9kl7qA6kWBZYXMcIxSUYR
 tlhFLX4V5pxGe+ljM8V/dAhcXst0uB1iWsPZ9i2NU5u5YtTuCVtEfkJdQEZm0mEHdo/UOuc/z7Z
 n1aJ6Y0A4GlRz89fRqNH4eaBi3/m41aJDyZyzjkSaQFPMgXGE7AT+4LF43mRLARVldTyIui5DO+
 CofrR6tvBPSUCBf2vF2NAGwfa2OyndkTOJnN1eqdX/HfeOfKgrK6K88pDTcn5dHnBTm0ROH85KN
 LlBbwcD3HN+TYyMHLbQagCIb2oyP/pV6JE7jwf3qwsyGKffBewHLR6XhboTuxfDi9evMkavAlTs
 1A9JMqfMUrHi1JNEU0A==
X-Proofpoint-ORIG-GUID: 8b3chvFG5bJbhDVWdCTYPUHgXAGkgEAq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 phishscore=0 bulkscore=0
 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090056

On 11/17/26 9:23 AM, Luca Weiss wrote:
> Add a generic-adc-thermal node to convert the voltage (in millivolt)
> read by the battery temperature ADC into degree Celsius (in
> millicelsius) using the provided lookup table.
> 
> This will later be used as input for the fuel gauge node (QGauge on the
> PM7250B).
> 
> The lookup table is generated using a Python script:
> https://codeberg.org/lucaweiss/batt-ntc-calc
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
