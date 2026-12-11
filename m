Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004769;
	b=lkuC55JwBe/KXpKcDtQmLn5rgxEyBy7igsY8PPCFrq2FZju58dIP2yGnE6qFPT78vqyK
	 Z4uNjtoDrUgHdpKlpDWmCuBUbuNOhxOMgbZXqjyinLGPX14F++WnHgFI+uciRrYXy+zVY
	 e0sKoTgGMZ1V1GEHmaZw+HIi06MDM0JoDaMaw9UKQ6bBYEacS+GRssGCP1LahKk96wN/E
	 WyaPvV8wy8D3DOUOHYeTKILfoEFJhNmtEaPdQcPzfaKcChC7c7mcBQti7uuO+ZKi6iHuy
	 9Gx74G8vWJR46xspgHzoXDcHhsLEAOOwNR+IdMNjklRcBQLsorwReF4t9wQSPRDHFOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004769;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fkIKEMtCGQVVRnWyU8gylsDy2EyC1fV4f/RFiDLt2sk=;
	b=H5PJHjr6XInh9YhZXBdnh7JtAlcwmRNYR1HJCRMuSLRp9LBjyZWRHgi1z5K3BNJ4sEDb
	 hn6t6Xg6u+WjXtwwJFtWLXKgnncKxMChoMeRUoMPjhFML/kXUDTGv+h6mgFaM2UJQgv41
	 0nzMhLES/WKQQcG/iXlPOLmAt53wFErqujsI9kas7xRMMdpb45oieXSzxhCm7GYBh/eJR
	 1xdDhWzm2MfMxYS2Ogrtb9k17AdXsiL5qf6WMLqCsRnJ8JdpVvKky8vGz3+MYjr9dGjw/
	 ukgaAARv+X5dRyIMT35HGk1WsJW9K7jq1LCoXG6yaiRs/THwrnsSju2BJPCQlqa0EYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pcoty+Zb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dOUJTHT6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91B50606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:59:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91B50606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pcoty+Zb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dOUJTHT6
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvWEK511407
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:59:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fkIKEMtCGQVVRnWyU8gylsDy2EyC1fV4f/RFiDLt2sk=; b=Pcoty+Zb5SFVx8cS
	NeuEQbACKX3YvF+dY9ahRQcvFReb3Sw068k5jtdnP10VrQnzTnfxB3xi5oBE1247
	D3nrLdoqKJzr0ovGgZODvWQxnC1ecGgXu5djP/N3OGJUwJ9Oymkq1hF1jDo311ev
	R+affVveZ0DvR5vY3vPbya78KIZVR4CLhSDGo610CNgybgFAKfyS6bGWvrIo1hEh
	77xqOGIJBbCiZtsWa/ytcTO60gdgo1Ow4dS2IjfeSCQbZ3rTdjU8NyLm4JsGrQ1R
	z9ZyXohYSSpLf2vcFumVXWWNz3ZKqRSnmGyR8Gpy45f9CJov0mC8AHT10hYiGr85
	ENUdHw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv25t2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:59:27 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-53630cded29so3414061cf.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 07:59:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797004767; x=1797609567; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fkIKEMtCGQVVRnWyU8gylsDy2EyC1fV4f/RFiDLt2sk=;
        b=dOUJTHT6qN3r3cprD3EFb4nq2mBCcwnMM2LWyty0sN7gWOo7Spq7rxnqr9JBmPU9/e
         FQAtXbArVBiMCCy9Wkd9U5sxGVwOeZ7oCD52Xg8pFf1trHGshJH7Bmgf3vIWKYE9u7ZK
         IhRowbHMDKSUX7YA9wbWMcalkc/MhkZsAiODNFHLhuNUuB3JrRE3DqfU9YHavHLn4rXx
         OweQE1+aI/CuiyYsS66FPZBIPmxYk7+E+yQL1Eqk/6J2jfukslCu1/NjjnTUAC9CwP9B
         bvpxkLjEeSDLN06akmDJTHadIdYd7o0MyGpVW9KD5EIAcbfi2edEsVG6FRFr4211CvpY
         4CBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004767; x=1797609567;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fkIKEMtCGQVVRnWyU8gylsDy2EyC1fV4f/RFiDLt2sk=;
        b=e6ov8TfpwO0s6ODamdifWGI1IXClJoI5hsYWpHAEIcoHqz/JXT9ZFn9vFICN1gqtdl
         pnIGuskW0qJFlpeLlYJv/4gIWto+Rtp3yKlokq1Yg1ljwmtheytNp1kD4spjfZ8WW+EK
         6dgsN/A3fpJiau9ke37Tio+WmNTYtKUA8xEm+1Rku/KGi5Gv7mWS4ETpzFs8VDTmJxxQ
         wyB7y1bZjds3ijS64jP50iODkYLHcPmhGMkBaeCTPbN9AcwS6Lhp2CGsd+cQndcV5o0z
         FFc4Qwux+7Pg7JhcByZTsnehD5VTCqnktITTDm4WO9LYT3CbTfYnIJlDEQmLsFwXDha+
         xiSA==
X-Forwarded-Encrypted: i=1; AL+hErHfqQUJI+IaecpPpAIJihZ9F7xIn9qnX1uzWEsZhDoBAUF4HpcM20lymO64KO0BbCawieNSIGr332y4@vger.kernel.org
X-Gm-Message-State: APuU4Z9RnIgZZMhv5Xm8mt8BrLNgK8i0UtMMRi/Kvra0ISstdGRpGafh
	l9wYnA/3LJ20TkOnNQV9vAEUraR79reQS2T+LCM3/FBQu8eEbzKcGOCGDEQJH0JLYyUvccjuYS7
	qQfifqQBCeOTG+5hJ/RBU07BkKz8szVgT+GqFdLhw/GvnAUUnwkuKYtIN+6izK5u8
X-Gm-Gg: AZFdTZdAyitnURJJnC5x/kafVafl3mCqLrsWdHMMxkWTaldeRad70FJmaFG3oN/hCbo
	vNwNxmBeMt4J7Lk4uX6TAaf7LLBzyafVYgreNL01KRsyZxDDfF3GCFbagu13MfktxuIEq5UD7ve
	JOKzkDcdC/2aa0/U24YaD5fi7bssbYBiLYZ1sUw+nb8Otk7wcn9lISnt5fv8fzr+DP8Uida/8wH
	QayvBLquw0OFpv97TZzVrrPQSAyj5j2d/pZYRkXY8XE1zVucLvAuVHOSTaUysUAeVRkMsU4LsPR
	iUNouAE2nzSgIl7WaSCfS8cXF3WIdhz5afnvrxEi7jU53omqakPDzXDlcFRdqzzJELNsTtqN+Ws
	RdR78IDSmNGe/6YwNAkV8aN8qpSHu+slqkBFV0+S8YiFcGMZECuj2aUP4u2Aw6UPaxuKZJGg=
X-Received: by 2002:a05:622a:a1a:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e9fb7b48bmr27703781cf.0.1797004766579;
        Fri, 11 Dec 2026 07:59:26 -0800 (PST)
X-Received: by 2002:a05:622a:a1a:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e9fb7b48bmr27701631cf.0.1797004763856;
        Fri, 11 Dec 2026 07:59:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d095085fsm94800166b.23.2026.12.11.07.59.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 07:59:23 -0800 (PST)
Message-ID: <f95c566f-b0cd-4368-a472-c0eadc456679@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:59:20 +0100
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
Subject: Re: [PATCH v2 1/2] arm64: dts: qcom: sm6125: Add cpufreq-hw node
To: Majid Hajiheidari <majidhhdri@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        =?UTF-8?B?QmFybmFiw6FzIEN6w6ltw6Fu?= <barnabas.czeman@mainlining.org>,
        Roman Linev <admin@mswin.me>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261125215550.1834075-1-majidhhdri@gmail.com>
 <20261125215550.1834075-2-majidhhdri@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261125215550.1834075-2-majidhhdri@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: cQi-8w-6MiQOmhDg8Mcp4syGJG-TCBLu
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1c1ddf cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=ophQJqPJKwR5cvLhMcwA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MyBTYWx0ZWRfX8esDdfyh7/dO
 8m8k1ylZOOce6xJSf1qR/WjD5gRaIxqQ6WqseJJZjm9VL1cUFfFzyyQPgK4nwFgaKDRAhutllyC
 eAtKgyLhnRq8HYLxDLDbrGsYxV1SbLj9s0VUxGgAEzx4DtUn7jxL8W0jsdC0LHCLW45BIyi56Me
 NQqjDigfw8d9LUzJ73hPB+hIQMPG1+Z0/bmMvpOnUaFH1A46eF6yv9D2y7+rVKceuQgHnTeztwk
 MxwaqaMZnvm1QhOsxu+ymFcWcPqovcE8U+EpmMN/o0AcAEMYBaC087ViAqczB5JNbaSUu1PoCv2
 Ih+cDTgaIlqpvFkLgloUa5F8RuAxihsmHUIwrTSHXAoJMUcSruWkWeqvrSGUddnSpEi0h6Bhfpc
 SH0kvaGTaxVmZgqOb7BKInfKPwDvp2RCiDHZlgNz+HhL1MKTSXjDWwtMRczNbyKoRcjcr//wW+e
 b5O5NZQibtjXvShoTyA==
X-Proofpoint-ORIG-GUID: cQi-8w-6MiQOmhDg8Mcp4syGJG-TCBLu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MyBTYWx0ZWRfX8eB4N6mUGe40
 s62RwxOQYT1o+e8dvX+zcwvzFanIaRSNNaVM5wpVUImkfc4MA2bVxKjT9Hsal1LTjpESPHadeBB
 lfcf4anpbgVi7y4mjmsIhtj84GXXF5M=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110063

On 11/25/26 10:55 PM, Majid Hajiheidari wrote:
> SM6125 has cpufreq-hw (OSM) blocks at 0xf521000 (silver cluster) and
> 0xf523000 (gold cluster), each 0x1400 long, per the downstream
> "trinket" device tree. Describe them and hook up the CPUs so the
> frequency can scale instead of staying at the bootloader setting.
> 
> GCC on SM6125 has no plain GPLL0 output; GPLL0_OUT_EARLY is the PLL
> itself and is used as the alternate source.
> 
> Tested on a Xiaomi Mi A3: policy0 300 MHz - 1.80 GHz, policy4
> 300 MHz - 2.02 GHz, scaling with schedutil; a single gold core holds
> 1998 MHz under 7-Zip.
> 
> Signed-off-by: Majid Hajiheidari <majidhhdri@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
