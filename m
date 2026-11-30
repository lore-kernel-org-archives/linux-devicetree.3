Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796029217;
	b=MC5aW+6YxNA5pzDSsMv9pw5iBxGQTSVcT4XYxTK9o+W5dzha3joPxIt0jKfJmW9wSi2L
	 Z9YBt+q21v3KbdqsQw3Iwcc59BmYrN6HVlDU4JbJpP9Z2WJyZyTD9kED92/B/TsdN5XFJ
	 JOytdDl6hhY4DvH22ZCsgumIuAhjgC4R3iMKBhxM+zfTDYZshHGmZDFW96YvTxH9I4TGk
	 fcY/9rDDoddSzr+xBTHGd4511dIIspZiyVwG9YGZqDpNveEOG/FV0cCLCom6GnTwTa8Ta
	 0A3eXkk/bwjDgGP8J4YqhvSS6nxUmTE9MpHprk8BpZQwroMUVxedV9fSzE1yOOJ4rkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029217;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RYOdWOclLCVI4zoPOtZ6bLvNXJ7VrZUC7yOwvCbMLHg=;
	b=fgBPncFw/Vxdq9tHby3/7aDFafsmR4E61Rz6QSVooEtX+TWFsKG3sJL2kUUbpM9gXvEf
	 IARQBRSWdQMxo2aciAFQHmFxzerahaCWBK27P8m24sVnJ1rtZ28BLcfy1HtogRHm8X0En
	 /ZArMcWDmwHozAyrQ0ik2YdGmD/LKutNBLw2KBKXsTuT6MMuCrAj7XqOF8W07qhb+3YBv
	 dTUafXcp0390IXjNzsYGMVy3Ns5axCH1uj1UdeUo6sQxYNUUXsle5RsXbF5oakaJUhxbk
	 rODm3ojcwuNrNSa/uTDPvsoIFXZWYA0yMGrq4LEbrfpWm+8WMbs8A9kxbpz6YNBAntg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GLha3CcO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OFuzJbSK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6B30606A327
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:00:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6B30606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GLha3CcO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OFuzJbSK
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GVLf3992506
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:00:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RYOdWOclLCVI4zoPOtZ6bLvNXJ7VrZUC7yOwvCbMLHg=; b=GLha3CcOA3CErCKn
	0bmE+2/7VBkb5Q0yi6LGsog0hhtvtQqd/n9FWGyl6MBzL8dy7RVBObTsxlhC8qye
	WaAtQjnUu7MJHYXsf4b0lgz5sptEudwmOtWAwfhKzuiWoVUdRXj5XK9fTsRCtwQ6
	A8vJdaBUXtrzFmF4K2Rfvjt3qOYF7RobuYUVbyyxVk4KfHxkjxb5WqYPvnA0/1j7
	PzL8diItcaecpkkW9m0+A6aqFCabUnz9PKoCzPw0N/rn84gfHhjpFEHnguemetft
	3eTN6wavqn1+XkpeGUxZbb0AvFyehBlKwZd4PGfVJhkSlLDE6TkqyDNuMuN3wZ1G
	OgheWw==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j90c1s8ng-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:00:15 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921288e18b9so18507346d6.3
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 01:00:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796029215; x=1796634015; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RYOdWOclLCVI4zoPOtZ6bLvNXJ7VrZUC7yOwvCbMLHg=;
        b=OFuzJbSKkaH4qpQT0bbxkWtl2SyoFxqSRoHZfsGI1ikdvm0ttStEoj6K/mgeIgax+h
         BC74G5keJhRa89pH5NkgHIkLA9arIMP9SAr9IJXz0tfJYBZCSMHCIga7iawCmwEr2tVz
         kGeQtqnML2kBzi2n6CI8FIznI1tn83mZ2T1ICtNyN82nYXTr0TrDBNzXO/gPHTLNTiy8
         i2ubDYVgNlcwUyCBWKM4pmBNJV9qjX/zNU92gfNgFjHTabpKKBPTFfvecForw1XiKbgP
         KwnvXCawo0QA9KiqfYtDVBYy9sezzUWLnbihfRyJr85X4uag9MjJomw10YVf8xU4DNp2
         dONg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796029215; x=1796634015;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RYOdWOclLCVI4zoPOtZ6bLvNXJ7VrZUC7yOwvCbMLHg=;
        b=BraEl//FvpM7rn28rIlHUOfQUUVQZaJa3mfEujp1knuTfflN7+o2hdPoRew4zbM7gH
         WcbQaO0HWg0v54LuC/YAVazOlRh8bUze3iTj3jsK3+uhyp19MzpVhhUusUMwuuR4Kxl8
         PUAo3WzQQV2DXNdZlIquD2XK0kHUYAQ1H3Zv/fYDDnbjx78nVLoPa0EzFn0AftiRvLrx
         uttcngHgIiAU1KJfRHCu/frsNkuP+vXr75XeICaX5fh05P0U+rkFxcic4Q9Di6y4FcLk
         qMGdW0AFulkwwHCBxVKoN/fbuDf90+sfIhlfbDftjWNQT07XhCMyyLIYgHiU3h5vWgl8
         UUQw==
X-Forwarded-Encrypted: i=1; AL+hErHtU74rPTPZuS+ebjf44Iy/aEg8t5EWxbOxDI529bEIhSPC1zwMAI5K8JydNFZpMWqc+MM0FODmgKR6@vger.kernel.org
X-Gm-Message-State: APuU4Z8dUiWUudo/X7nDVufvO6zCrR/gto5dXzOvVfoiaorh8QhTO09w
	DHhnczCxdrfx4okxB6Cvm5PxP9vB0sZka0x4lK3uGI2Jmgy1JzOuGT6q3hPj2qH5e2P8KIpZoc0
	7YrHmX2NhwiYFoNqwB/NB4m8hxjBC+SbAcIrThBQP01KBvpkphXud7nn469FPR02e
X-Gm-Gg: AZFdTZcNeGHpPUed/1gQ1uCOQkn5aQDHFXpRMAAhHoHlVAkgfh/tBIZn6qlGCRKLKLu
	rrJN1yVuyzlMnlfFuhEAL5ECGQzGzA88OzraGGXPaCoXmIGeZQEAGv1TuT9wz2dprOzgwnlxxBS
	LKfbm4utGuBO70L8boPyeZHnghJF4yuxpMOpPZnlX7gkrXbkowLD+3sHlhCVeS8yEJltDBfNE5n
	LsjNyZwTCdtV+WzzTay9AL4xfb4kZKXcQNAHH0O1Jsz8YCKRAAwP0ATEzvZCMOYit8lGRk2vf60
	UYaOmXqefhd1xx5VGtkvX7VybviYpk5eMSKNWM3rk+6GYVfme5g3/UJA5GJvBOl+QwgJfI+/W8b
	zydcq3woOa9264QRCsPih5y8n9WTWjq0xBuTJPu/MzOFBbfssZAbuVC2i
X-Received: by 2002:a05:620a:72b5:b0:949:ee76:cfe3 with SMTP id af79cd13be357-949ee76d22fmr4049796285a.0.1796029214582;
        Mon, 30 Nov 2026 01:00:14 -0800 (PST)
X-Received: by 2002:a05:620a:72b5:b0:949:ee76:cfe3 with SMTP id af79cd13be357-949ee76d22fmr4049784485a.0.1796029213988;
        Mon, 30 Nov 2026 01:00:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370fa8a4sm13950758a12.21.2026.11.30.01.00.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:00:13 -0800 (PST)
Message-ID: <f4a7758e-463e-487d-bcc5-c0dd8765ee52@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:00:11 +0100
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
Subject: Re: [PATCH v3 2/3] wifi: wcn36xx: Do not enforce interrupt trigger
 type
To: arapaille@atlr-engineering.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Luca Weiss
 <luca@lucaweiss.eu>,
        Eugene Krasnikov <k.eugene.e@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, wcn36xx@lists.infradead.org,
        linux-wireless@vger.kernel.org
References: <20261130-wcnss-series-v1-v3-0-d8fb64bd551c@atlr-engineering.com>
 <20261130-wcnss-series-v1-v3-2-d8fb64bd551c@atlr-engineering.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-wcnss-series-v1-v3-2-d8fb64bd551c@atlr-engineering.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=R7+WitRX c=1 sm=1 tr=0 ts=6b0d3b1f cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=Knk3v0qlAAAA:8 a=tb9nwaExClVePTS4VbkA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22 a=L2g3GqtBoyQv0ocsUjqh:22
X-Proofpoint-ORIG-GUID: eqdBHxWkiMui_ezj5SB--mVakgxY4VH-
X-Proofpoint-GUID: eqdBHxWkiMui_ezj5SB--mVakgxY4VH-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfXyB/NnNmXheng
 hPIPOpHTfkwaLboUWbPKj0fDVK5AK3n87ZeVz2GLCJFMXIJCuctaS73lK8ojTuq1FuYV8SBhgp+
 O5sCcza7DIvBIH9M9v0sAluHYzPbEh6nIQUkuRO/BfG7otQ57jpt6h87TuWIhr1glPp1CfBRrTJ
 nWaXnSN9Au81QzF/mhtplEZBjLQLDMptoARNFvEuJ5uuctpDEFFeVkHsuSFYDINeCzzFw7oN8qa
 hRDUgyuMlz/Sj11fGECoUAk2Hc9Iq1AoWQ71Sd6HYzTuoAqkKGllYxqGpPKkm6LI9S/c+fA32E8
 h8vfRyTVrUkO08Dd0TuNrylzSgcmlMniYqbkuGGILPIFtEVkLpjhvl/UYrtPCjTMhrpCabU3Q7E
 HX49z0Vj/y2eJePx7LZxFNGJv+IGcvfoY6Tj9z6xQM5vXKnQJjA7AQENnNgweQnRFpjw44sQaFV
 h0LcgRE014dTRGb9ysw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfX7KrKPnA5EsNk
 xBJUcB8DYUaYT7PanTZdytYN9tCjDkZjfPgGiMR7Mu9WRJTGZZN5i8nFPWTjhNDpBqZellmyxvX
 KFOwCOb0oT29n0rraR4+pj/9yEbR1GE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300035

On 11/30/26 7:22 AM, Alexandre Rapaille via B4 Relay wrote:
> From: Alexandre Rapaille <arapaille@atlr-engineering.com>
> 
> request_irq() with IRQF_TRIGGER_HIGH stores level on the IRQ mapping,
> which outlives the driver, so a DT with another type gets "type
> mismatch" and -ENXIO on the next probe. Rely on the DT, as ath10k does.
> Every other in-tree qcom,wcnss-wlan node is level high; msm8974's DT
> fix goes through the qcom tree.

The last sentence has no business being in this commit message
(which persists in git history)

Konrad

