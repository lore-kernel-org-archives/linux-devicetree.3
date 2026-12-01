Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140410;
	b=jOG3KDLUQlFyNPKoGKPqhe+OelgWFflhfghzZxEziNhHP7lzt00tqFomNS3+K9uUEdlZ
	 9FwptiDGv1KEmXXSRVIt7gNA0fkmVBMAaYIUeLIm6i2kemDThLHtavngihsaseiIO56PE
	 Pk82CwdJch0znfof/uyYW+qMxPBUA0am926xsraj4zmt/0IeERwAQUX1Zo8uRJZaL0zrz
	 NBxfTeqhF7ozaZrluWkI8p4x/mitiZeGeK4JhmFegUyBweGgpXUWsm352j5BI8u1YfyOt
	 Y35HsVRVjJ6hHbYDAC1KvgdeZqm7WnXSql0mCk7ekB8G2SlJgDwfg0j5f/R0F2G9zRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140410;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZKqkYyhseRr22CvVDOcuOQsPhGF0YbiTH/RfcW6khLQ=;
	b=bBPSS7pSNJ2t85AUvfdIOPN5KW/eBBttd8oWTnCyD9ZTr8ivupOmOEYRRU+4RrH1Z1Yi
	 7jW0iyKccjj6xYF0ISzV1iJQ9gNgvzHujwLg8sgrwd45vsoEmtHB8Gr77D0affJy2f2YI
	 lDcv332sEJTTj7s/tmsF3aV+U+2nvyQeWOny89ARxCeL4VJPNOkY7nEKNZw1FlkdrtkUd
	 pt3PuG6s8e8SP68ftaH3BRY6UT+Hd37+fRP5C7E9YoLwhOGc7LNxxehdCPx6uF3dVoVeY
	 ynClEEN+w3rNKw8LShP8QJ1tbtvyEeG0WC3MO76qmyXt8FOKWaIMikvYgaYtdU7+gPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=egyMQU+V;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GhA0Ek9b;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34E7A606A325
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 15:53:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34E7A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=egyMQU+V;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GhA0Ek9b
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6iYc1996710
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 15:53:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZKqkYyhseRr22CvVDOcuOQsPhGF0YbiTH/RfcW6khLQ=; b=egyMQU+VtjtnPItx
	lO00sfKrmANxEmsFbMtr/PwTsY6OI/XJM94Ba8IIoNiNKYQO4hFDnbtFii9vZ2MW
	H983vY2H/inRj3od+SCllBVWZD/7xVA9oqrnPuCQMFYp7OPUUdKFTSG9qonawhP+
	TG41UbtxJNvf0pLUH1o8Nq6RcRIJT89XLfIwaOxWYhyvVed7SuZPM1++9fz7SUbB
	OKZPJwE3SDM1hRMDeXIl8VnYkdz+DQbGv53XEr5Dq6zu3gr8VzLKCE5AwaYXWEs/
	IS2jvCvrOT5E6t+MCbaQnO2iQosuOeWIR1vb9Kn5NLunTVI3rze9VZOb842rvXss
	4i1+4g==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbm3eu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 15:53:29 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5c9e0f047a6so480758e0c.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 07:53:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796140408; x=1796745208; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZKqkYyhseRr22CvVDOcuOQsPhGF0YbiTH/RfcW6khLQ=;
        b=GhA0Ek9bCBqGehLo9dv7qMJ0CDlBV/P1xg73jHVqWIVxB5UN1VhWtqCVvkVD7bYSQK
         SRatTiSMaKlaseKmy2ncxtvllB1vp4oqc6/1pLU4VUKzK916vmnbptl+A0CiO12ohlL2
         uJ9lZqHpYJmPr41rdFv82rDPfzGnUoEQi1BIkMSxkFMDp37Wxq/LcJ/fq6g1/ffT+3Ev
         RIGn55OQAR99Nc4pfxpbd7Sg2xze1j3dYYf9iR2zLQgW/SiHhNZqOVD5S5N97+YNhSn0
         t1VBhvcYjImPG8JLcpZQHZuHRPke9u0Nl2rnlqYUzYWdeyZ09pPjkr8nZ7ckE9CuNqdC
         yk0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140408; x=1796745208;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZKqkYyhseRr22CvVDOcuOQsPhGF0YbiTH/RfcW6khLQ=;
        b=DkPoF09UHkd3vIBpFdom+yUJAk6lH5e9f2uobviI9Bl6QAm2MOlgHcTmA9Qxf3/g9O
         K34c9uNQ/AEZ7nmMgVGHvFi2ptfiF7eEOBtL9MszlXxFONef7VxQ/pOM6lZgnnNony/g
         c/SofZJgfMQEh96GRE/6fId0vj4lbpKquHg5Fd3R7r/eVNGKhJg2C6THr/00rNwOar1U
         gZ/1RFWpdOnmhWg3wUll8mNGt6mMZIOxikk09NVxK76Jjz4qN399hMgXKokVQBJBxdif
         L8kZTmRNVLBMHAMuen6dj6AwEac+KK+/C6snlSo+RBIXmzhIYyDltUScjuExN0ZhoKxq
         DCGg==
X-Forwarded-Encrypted: i=1; AL+hErHbgJIRZrb+1jRhNmH9BrSHjzaVZUMfq/FHJCGAPQ6QxZ/7CuKnrrnp9lySiZSGP54CxQRSbBLyODad@vger.kernel.org
X-Gm-Message-State: APuU4Z8OJa4xn8DiZUUPCf4Dgn0IpSd7tThnNnmdrKaIl4V7VsJ+Tt16
	ByW5oDp+oU5tRwd3vKHpNeOJAB7M0x9nlvaOomuExcc3lkHOJa/tY5j6DZVAyLPahAdJi0mzLHK
	+l2k6jcXdoSVXey61KxAA6xCXMFq8GCHdA6aV/9vnW1OD9b7igtyp2+GaOFadBR/8
X-Gm-Gg: AZFdTZcDeaKIec6utp5VoO8edOYFV3xOQml0u60jqQXgynTs9Jtemozu5hGkufQVDoY
	mgSimVeLuW4cPgpS/UmdOh9UAsqdER4+9XZk6DzZHIi9nf1bgdW5VtuyS2Bfbqrndn1PrSn3jTG
	VrFtg2M6uI4BORjUHPYEGZsXql+zm3cYoChI7U+dy/Yk+zBX7GDX7OyhPxR1xI14OycYvQ8CFvJ
	gsOxo4JF8q6e90hPmNNyIe+B+9DgdKRfbEnu9OZKUOR70WsCZevRHfFbeTL2ND6YmlHxC158FfX
	hEyJSVk5ePNrVoxu5BDT6+5dBF86yMzv0+f9P0l5Lo0xGRRIU6lU/1gw0dtrATEDjie17yV0yw1
	bHj/pykd0Lve8EIqYtj5xBkmFDtF48U1AT0zbnJJh7zbNYfpMzrFIhxta9cuRrBOCP/tRCg==
X-Received: by 2002:a05:6122:6b86:20b0:5ea:b7b5:454 with SMTP id 71dfb90a1353d-5ee8adec997mr29328166e0c.1.1796140408281;
        Tue, 01 Dec 2026 07:53:28 -0800 (PST)
X-Received: by 2002:a05:6122:6b86:20b0:5ea:b7b5:454 with SMTP id 71dfb90a1353d-5ee8adec997mr29328136e0c.1.1796140407879;
        Tue, 01 Dec 2026 07:53:27 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fcffdcf0sm292047966b.26.2026.12.01.07.53.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 07:53:27 -0800 (PST)
Message-ID: <2a447b5e-5465-447e-b5ff-8a7fb9e89f2f@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 16:53:24 +0100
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
Subject: Re: [PATCH 3/7] dt-bindings: pinctrl: qcom,ipq6018: fix the pins
 pattern range
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski
 <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Luca Weiss <luca.weiss@fairphone.com>,
        Sivaprakash Murugesan <sivaprak@codeaurora.org>,
        Selvam Sathappan Periakaruppan <speriaka@codeaurora.org>,
        Rajkumar Ayyasamy <arajkuma@codeaurora.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Martin Botka <martin.botka@somainline.org>,
        Srinivas Kandagatla <srini@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>
References: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-0-4cc1a5c7ef72@oss.qualcomm.com>
 <20261201-pinctrl-qcom-pins-pattern-fixes-v1-3-4cc1a5c7ef72@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-3-4cc1a5c7ef72@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0eed79 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=8fLUPrMjOBglEAzZzx0A:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfX9Orvao+3dMI1
 YONNA76y30ClNK8CJmw332x0V4fAuTGql1aw7bDzBixaz3bEEAcygEmM9Eof7fudtcTNizdugcd
 O2veYhigjALNo3DXuji0+oqBcjfxI7c=
X-Proofpoint-GUID: W1UHHDCy2b00O8dpXFidxNvpC6m3i2wG
X-Proofpoint-ORIG-GUID: W1UHHDCy2b00O8dpXFidxNvpC6m3i2wG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfX5EpPm0+jq2Fw
 40OEFzF3v4A31h7GbqvLry0zeKpoU3OuZhdMdz7B45s9Duy27sca5DBuEaJL42EK4MUrq1qnbIY
 0vFJ53b4ttnR1e2ZlJGv0iHoyonLM4JCkBCbjkvqoEkvAHaWZDi7lb8Clij79IOxFs+/KsP1sL3
 dvSNTX6aKxzdlfKmIEtJfnkfOHiwlXiHiUueZvIC8p8eoQkaTKE7rXZGcYS/J8YOj66pBUwqO1e
 f6VecP85pFtQyc8iSY3kKLA+cM5LQjUIDMln1Z22QKumG2TBfYW61vYRCr3gyZrRDRSSxL3yQuD
 AhCCcqbR/oF6KyO8X6UkfQ0Gv8T/bmj1s/kgCnFs8j2NmpgytvoWzTUcLhr28ZsDAdFBrquAhQT
 4cbH+w7Oyjmxlh+5MmEU5OzRtFwqydzwX9E6ulA9xL02DnGLxHie4TsrbVIS9EXoKoUrTlcPk0i
 4hhujdYS5RdAiOlwAjA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010063

On 12/1/26 4:47 PM, Bartosz Golaszewski wrote:
> The IPQ6018 TLMM has 80 GPIOs (0 to 79) but the pins pattern accepts gpio1
> to gpio80, rejecting gpio0 and allowing a nonexistent gpio80.
> 
> Make the pattern match gpio0 to gpio79.
> 
> Fixes: eed1015c4c42 ("dt-bindings: pinctrl: qcom: Add ipq6018 pinctrl bindings")
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
