Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646419;
	b=qOhoiwPL6/dk5mRJqps3zPKqu76COjHg8z8XdVTIoP//cOu1FN+QWZxSFeCyOZIYAA45
	 Zc0b92An3JST7GB7Ss6KKZepbQ+0qs/E3O0z4eUldJpsYA2jk/rRHARX3VtBKZG/edzTL
	 8UeMjfaQ/bzw4J+XvC5FAo86+vWTmtc6XCVwph222Orb1c6EfUEaczPl6khKFV2x2Uffo
	 v0fGGBOnVLbVsG4rPRWQd8C5kL5i768UJnSItdRUidH2hkbaXQT/5vRQEz4UNidSmq358
	 2O8WX4rpPohxhrzOLOOqeM0xk3gc8QKAuBm+TZW+yS4bgMoalKaQdyFdyz+MMjelJOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646419;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SC6bdLzA5HkHL3/6mI76mg7wYyuGCvT0hcg4FJQZh+g=;
	b=piRiDAarUIftE5x/OPZwr9sQ4ZR/6vvLSAu8dpXgJf0BpYWIlTo/yJpVBPfsxtM4aAp+
	 T8lnmPQRDc1buWcAc03BnrIM+ZEudXCvJkPD/gVyhGlpirgIg3Axu4n+/U62GCTxOBqBF
	 AQjFt1G13ZOKKb+muFXBs/jyxleLkdV3KrajWdLn9ZmkDIFc+TVNtji99ZGOE4vLZKCFg
	 Wt8+l9tVLwBGiGM+xkNIt68x1+6Firmsshr/u46aRPx3POUCH7XEw/oeAb9EJe2GONOQ+
	 cg6AdkDyPLt6gYI92rmP4/yErVheUn+oxuLGQ8DurD+FtEvgS5dAx02ys5HYXDGva6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FcIy6m2k;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kVJOI5tu;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB9FC606A32D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 12:26:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB9FC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FcIy6m2k;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kVJOI5tu
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQClx2404906
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 12:26:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SC6bdLzA5HkHL3/6mI76mg7wYyuGCvT0hcg4FJQZh+g=; b=FcIy6m2kQM7DTU12
	MilUGcaYnRYq12jKBrybe2qA5VeHSgHXyMFd7fWRenc+TfwMcq1mbiNiX/FdVQCZ
	QhXF0Vnd9yS+RVM+NSQnF0tfZpPSxkr/LOHENyF+5bvpUudya3JmgBmQsEysfJVU
	tdtExjIpvmdxYHZG+78b7ZDGOC05D8mQ7q92QS2zVkxAgWDIIk5TDd0t94YGBQgm
	5lTFzspr0W0z1ZAqPILrMugp/QVgYhAUX7bUUNrL6Ael676LYtVm7v4i5QFVOoyJ
	QPQgmeC+NlCQdWWIMfKq/TAPcL2O1XID56Xw5JYbthCpMBJqP9v81cKKCDFZVLQe
	R0cZkw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdpk0sqp9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 12:26:58 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-53657d237ddso5628131cf.2
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 04:26:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796646417; x=1797251217; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SC6bdLzA5HkHL3/6mI76mg7wYyuGCvT0hcg4FJQZh+g=;
        b=kVJOI5tuKby/u/XB8yW3JYaGnSl8exHvMMJL/GQlW2zDiZJJYHXdLHgqZ8gWs2ebyC
         q3bBBUjcpBdwkptJGGy8CUiGfVLshgI93PUvZPpQsNahOT0kKeRm84zlGzv3/kD91i2m
         8OtUEcS6id0r4qD+e3TUE+t1cWNUCslxtzddDhtT58fXMdrgIfL157uaoz3GXa5hweyr
         frZ70X8tFErDKcpnfBWyacZO0PqPumpkR5Czi2Q8QQRD1vpWJQmMChwyC9T5TPmqaaQ1
         DjepmHrlLXI7qcuoGszkiZjNpjklxdCuohNgpJStTLiHKgkiW41YRCW5lvTNrmRpSpWT
         wDeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796646417; x=1797251217;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SC6bdLzA5HkHL3/6mI76mg7wYyuGCvT0hcg4FJQZh+g=;
        b=gzsRT6l9J2IN5eLE/FLCPIdiczVrFmhfg6eKNhqERuhEQU9MwfYKdVAjynJauFbXxg
         ExVZQD0GQN748Eqm4ZYqKq1N1LMkNVaMw0m4GdoI0PPoHmYLJ/BupUnlYC4s0iQrTCmh
         TM1nsidkHS1Hjk9e8gUc6DGLX8rDmR7n+nuFEWk+zRtNcrAktRqpMf9MudZ8S1KxehOo
         p7aX1j8+Fg1WS6zAlGNxFlINO0zxHeRUilAAZpv8G16polnJzOYgqY+nMReJjD1TsjMX
         YTRzb6eJQwAzfwT74QsCW1IhKzf+TDCRhL8Xmka5LREFpz7ju9qz2j95t4M9wuooBfoT
         KNjA==
X-Forwarded-Encrypted: i=1; AL+hErFozUiAMiYvlV8e8oKyfB4GeGNIVbdq5VSLEYgNB8SL6mNUOqA13zFwiXyIHX5q4+HNRCCUzSzWQ+Qp@vger.kernel.org
X-Gm-Message-State: APuU4Z+Oj/PM4UX29EpSDUBHoQp6YObjdsDXs5NHsbp0WquCKAuByFNf
	D2nGYl5beUDBQViXcND4HpUAuKe3Tj6gVfZOPmaw64n2ZWkBDXIKQHCt6cJcKyVvLrn5HScf5M4
	Or5k0rZdWjC3Mk1RszEIknMV+OjXRDT+2m3Sm4Us6xKQtsJrkYA0yL40unxT0IFQA
X-Gm-Gg: AZFdTZdirllrPCfuMlJT2TWu0QET0ZazkKIzEFuiL+Ef2AwfxqJ1yPf3D2yRs8EXCOg
	vySUtUzNnBN62IlDmqGbTk8RJEMXmNRJy3qm3S8rfCKbgQ/jWprTLM04N53BRx78lxON/Bgoijq
	OQILGcdhVpsi2onb6KHH2ZV+ncOCB4cekNxQ4n7mqsPyz2s7iqK0/ybKI6CHheRkIybOUFfAKie
	BrFkVXfVsN/IGP93T7TnPgvtxa7JZJh9XnRd2dYaPqURxi8CoMMojp5xT1/cw3sEzbeI+vtXvvz
	aGpR6QDWNsJ6NYKOr1w5GT3wFEsmjuBOsRZ7lwwLzzseNZajCp4krP2j+XzeEjn5m+CgDXAZTqP
	KSiSDWXBb0R6mckAxuyQRRFohWji7fmT4RrgKOXY9jNEiEle1cx4KNd0gYnqkhafNVik06g==
X-Received: by 2002:a05:622a:e614:10b0:55c:3b7a:3cb2 with SMTP id d75a77b69052e-55e46018f5bmr104327431cf.2.1796646417106;
        Mon, 07 Dec 2026 04:26:57 -0800 (PST)
X-Received: by 2002:a05:622a:e614:10b0:55c:3b7a:3cb2 with SMTP id d75a77b69052e-55e46018f5bmr104326881cf.2.1796646416324;
        Mon, 07 Dec 2026 04:26:56 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b38049esm423491366b.19.2026.12.07.04.26.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:26:55 -0800 (PST)
Message-ID: <e3d4b816-dfea-454e-bcc5-171b63ddd216@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:26:53 +0100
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
Subject: Re: [PATCH v4 3/3] arm64: dts: qcom: sc8180x: add IPA node
To: robertijtsma@gmail.com, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Alex Elder <elder@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261206-sc8180x-dts-ipa-v4-0-ec706490b5bc@gmail.com>
 <20261206-sc8180x-dts-ipa-v4-3-ec706490b5bc@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261206-sc8180x-dts-ipa-v4-3-ec706490b5bc@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzOSBTYWx0ZWRfX4xgX0817DviE
 sagGgYuEi+q3O8CMNUquuYORcCaXgaMjEbCplTzRwjAcpajIg9D/koRcf6z8bK2obbIrnItegx6
 QHVwXKBbEVxfJZQcver79vblbL91U4aNM23qscUYmux0F3G0KzsGTpbYx8bFJHAkk8gSZx/4JtF
 2kJ6vq6X9Y/5ao1ffij5s9E0fwg44E/e/s7aNXe7xufAVrQZIFIxHRdnh9PvTmK7jH5GCv0uHzX
 /2FkfGjjQsyls0VckP98zcho+3sgJUokMaSOv+2x5nXGpyXO+Fqde6xLfaH2hN6ux0xGhHPJV8u
 TV9GAr2bAEWg1EGJmMajBa01y4ENcGeyjWpXVij3M1plA/lkY8oeHdZtVvM32sinqKMOp7eVdrb
 stwBpcPG8EdsbYSXsciISOBXAm0GgL+fTZEljx2iuplUwVSr7207CjFQOrcqh9hp2SUvd033lKx
 NURvbGJN4H23tWToeIw==
X-Proofpoint-ORIG-GUID: CNHUJUZC-fwtMhbYaoLCff1a_STMXHAM
X-Proofpoint-GUID: CNHUJUZC-fwtMhbYaoLCff1a_STMXHAM
X-Authority-Analysis: v=2.4 cv=SvIFe/O0 c=1 sm=1 tr=0 ts=6b16a612 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=pGLkceISAAAA:8 a=IakulQSASaPAG_WkO5QA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzOSBTYWx0ZWRfXwFNpxK6j1QVH
 MDp9TVZyC8mpiDvhnOeMfgqMOWHZvHghdbloc50f0OAMZJvtYWO3e7tX9kWxGL2I1P6iibLvgAV
 WaI+cbkDSF1gn0gM8u1lTznAp5lkLlM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 spamscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070039

On 12/6/26 8:30 PM, Robert Ijtsma via B4 Relay wrote:
> From: Robert Ijtsma <robertijtsma@gmail.com>
> 
> Add the disabled IPA v4.1 (ipa@1e40000) node and default ipa_fw_mem
> reserved-memory region (0x98700000, 64 KiB) to sc8180x.dtsi with its
> register regions, GIC and SMP2P interrupts, RPMh core clock,
> interconnects, SMMU streams, AOSS QMP handle, SMP2P SMEM states,
> qcom,gsi-loader, and IMEM sram reference.
> 
> Delete ipa_fw_mem and the IPA memory-region property on sc8180x-primus,
> which does not enable IPA and maps adsp_mem across 0x96e00000..0x98a00000
> (matching the existing gpu_mem deletion).

Why though?

In parallel, I found that the GPU mem region should be the same too
(i.e. undeleted)

Konrad
