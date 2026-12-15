Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326777;
	b=Owv9zLC706HpEGzmXUTapj5MUExZx+9ct/Wf8ENzXqOMVcN/KuxJYok1JUIcSj/avEVk
	 WP3zTP0NWHKrWF+hvi9ORaJlEMemKlu1Osd4iTHdjLbWDDTWn58F+k1pIz7SHcT9Wj8k/
	 hOFWRxzr+7Engsoz/n5HTuB4ruJokOF9K79agEzVDgKmb0Qp76/5423PdJaqkvMobrudg
	 BttRkqF7+0A1m9kZcHEW/64tCDPGMLPmw24bXrKQy5oVuK4j18+tOYdH5thgyKmnAQMCP
	 srBcJlSsANfwHNQeg7NLFXJhR3xosTrwkJCdv3gM9jrVvPViDbL754YFImj2ctFoSIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326777;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BgH+iDCIVFicUr1QsaTojvuAasTEX7DHawKJGUprs3I=;
	b=wjrcsfZDhCItToGFHKzP6q7nDXX4Bkoi3JY+/FgRNAEvsOtq4ljvJ8oDX/s/NWRoxmPt
	 IQ0nsy/JDi0sCe6LM4C4urXYa3ultPjjIwYVvRIApd6i9bTKy4Ppbp0YPL6rAvNoScDgq
	 ck3gWk1zy+mbp2PJh7NJcUdsLrpFUEoGVp0gDLQY/owgof40Nb+w6qIWJKEHjIzCLrTGQ
	 sTmVr1M9lJaCmJP1bMT5zCF1gvkAk6iuGx1pY30iPhmCGziSQ4bjPimj9q950CxumALad
	 Bw9xhbBFzeMglvREVC+VyWJVp49jpU5GEvkz64sCHZJVYlbOdyV3ZkohdfaRrOuexug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E2n9lkm7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VykhzHnt;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 654E2606A69E
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:26:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 654E2606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E2n9lkm7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VykhzHnt
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9GvLY726525
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:26:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BgH+iDCIVFicUr1QsaTojvuAasTEX7DHawKJGUprs3I=; b=E2n9lkm7+MYLS4nD
	q4y9z3N7nUkrl1m5S5pjwglzVBUjL4jMrzO3Tli0vN7N8Z9GiQkmqVorqQnvBbqI
	MhDkEsEAme4KoV5v9+j38Q/Lq9zOiZpP9wjFcNIFK0eX1O5WBguJ+7YvjX5jFCVP
	BurYwvXsLX/ZCi46lGiRnlmwhwB0lcM1iZ1SLk/r6q/bcAt6YkgTPbWthWDI5ewd
	AaQD3ejg2s9BslmpeFJJ2lbMuGu/JaKOXc1O6YNx/WfV5NKTDkpxX6mHCZT//+5z
	GpOVwDzrLMOagw9EPURdtP/pLkfz2ymwhGOtVSQ0VoYG4wYoFRkHNsQ0kvS28kKS
	FkIkRA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuhsve9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:26:16 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55f5dd405cbso1321461cf.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 01:26:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326776; x=1797931576; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BgH+iDCIVFicUr1QsaTojvuAasTEX7DHawKJGUprs3I=;
        b=VykhzHntdCzgBeQUDFkj5zWh/86Yj+aCQn+L0OJdPHJiYdFIo5A+akl3q13zVeBEda
         l1XQ8GA0tn3A1LKy5J9x1G0kNcPTiw8yYV07TPBcTXUyf5s01exi777tbJ57Q8QrEdhp
         FGYGS7iMvQiDN6AFigdTsQXg0u7jd+jsySK0uFETtT0XQ8kV4459+gMwTMueTqU3V7VT
         puwOeZMsL8eB6j457oMMGqnwR2LKPLSCy4fHUUXBLCM5/pxEwHJQcRmKCA9zWsfU2Xva
         eXJIfIaFls7fy4/qNgCWpf0pPwgsMy+joHeldXxay2U2+KvYiz51ztATVdi02heeH1fq
         C/Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326776; x=1797931576;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BgH+iDCIVFicUr1QsaTojvuAasTEX7DHawKJGUprs3I=;
        b=VYZDpFf/qmcil2UdZqHV3w1sLI7RqYZgxBmD37GTKFyHgRQ1VXRJIdN1gVuk5khdzr
         RGlmaWcZ6dCkNar0mFKlrMfQH86XmJlSoGp0Ers5+IxzybSP9FXDDSWhrig4hl8UNlia
         uD2M193pEA1c0ZjYTs4xwzzXUOIdmamHpRUQQRinAhGYSHk5Vm/ck2BQklkRlZ0BAgaq
         jdpQV7f62wJVpXGKDnnLEjKK2I0lxWrC8888Cmgwv79RhF5C/dXd59BOdPtgu+H18FM5
         2BkEYaHnHXZlh+E2tIkftZ6F+MrQaQdEm4br2x2RWrAjLouzDp/z7jy4RiuGabnAdaNg
         /3dg==
X-Forwarded-Encrypted: i=1; AL+hErGSDLS5xf1EODVu3zt4LaF0dFzzqqacMBBfhbY9WVQsfVsmbQM1/YJMBJldf4zCXfetsxOqVzRlUiRF@vger.kernel.org
X-Gm-Message-State: APuU4Z9tleAiSfCQ9cpWYIFC0qneIgrcgdOI/HviTAiRFGhGixCL0ZqM
	rS5hBNSsXFabDOXcfc5QoLwjRsrWXw67ahc80G4QMJjQXKTd6AQeLEGKXMEXAouLhP7Y7N7bkNJ
	rNjpKXFjyQxmf0Hp0EL4gTYTFTUHNsKWCjl0gK1yyC06VhDd2x2cV6ysbeiiWcZBM
X-Gm-Gg: AZFdTZew1G+zm+SlpKwFzV0Tf9V8CKyCcBDHkmjr8t/qs8fTCuYA3+hgtNk3FUpad+B
	JzRwsYjJyRwHfsQENnb7x04fuGKyvsku69uwfcfW51lP4kowX7uMiTx4U/5SZB7yIiMgQiWV00S
	WAuQNvDQaLRtDBJJ5PO8LZPb6ShTRaJTAmgLpo5z+9rHv7hgFOY9HX7jdlxjejd4ee7w4sCprPA
	C7CTXF26NjFStzbMl6+prxyzSokKuB8IyE91wD1MeqZWSn74Wd55BigUeZsreoMLKBveScgio/b
	U4TUdZjrt/nUDxPjrg39WQrcivTKTigHRmw1bArOp0LlRdDooEnS7Sveqn6EhwvH1Xh1WR+3IGD
	0NSyWToUJECji5+lQLNOFRFofrHzb5PAxQJ1t0FAMcNsuzXAs4eijeSLPPPdY9qUft15z8A8=
X-Received: by 2002:a05:622a:a7ce:b0:55e:d23e:834f with SMTP id d75a77b69052e-56030290345mr31895491cf.4.1797326775678;
        Tue, 15 Dec 2026 01:26:15 -0800 (PST)
X-Received: by 2002:a05:622a:a7ce:b0:55e:d23e:834f with SMTP id d75a77b69052e-56030290345mr31895041cf.4.1797326775083;
        Tue, 15 Dec 2026 01:26:15 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ed40sm36128166b.38.2026.12.15.01.26.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:26:14 -0800 (PST)
Message-ID: <8a1293b2-5088-4390-ad2c-7f62f6173f42@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:26:12 +0100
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
Subject: Re: [PATCH 08/10] arm64: dts: qcom: sdm845-lg-judyln: Enable fuel
 gauge
To: david@ixit.cz, Sebastian Reichel <sre@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Richard Acayan <mailingradian@gmail.com>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        mfd@lists.linux.dev, phone-devel@vger.kernel.org
References: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
 <20261209-qcom-ported-fuel-gauge-v1-8-44e9c345ec53@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-ported-fuel-gauge-v1-8-44e9c345ec53@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX3aPIHbFPt2BQ
 jrM6YRyYQrYEXHZIA+RQKJIJXJOYbdohkkE80LgqiVP+Y9ddmaq7ruNKt6K0Q7ZcYlBCErwh7yN
 W5kMYRjFmTW/vmompfQGXwYujzpAteekFnenxYG1vV0G6bWqIt3Y3Sqxrt/MP3Szvv5fcmLA6kd
 4QwRO9zhziqrfrKJo6U6mND2F8b3AwYHUGRxNi6RBvw94y6eiS+q/SaPj1frOG1uksXnXSMRTny
 KwK3h12zgdat9MkRNqeYq+3n5ZRmwerhQEuSNJlA0Iep9mVRqFQ1mzrjXxReQJj+P2T+RdvHW/Q
 IphSEtu+ED+Tnp+ROi4gbn/qYrZfdCIoXslT+yWBDMuZ+PVvMKT+2mZVbIH5tu6o0KAGLe52e3i
 2WmLLR9mH8SCHCjkLKi1p6ht8X5VA4va8GsSL8G7CQlrRp7+9r7gQrUlI/Kzc+OAbP1oeCxt4N7
 2ImFJlqoTNDXiRxYksg==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b2107b8 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=H5PGPPoHJ4rsCDFBmSgA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: nBzTRHtpfq9j7RJJu5n4Mvfg954cGXJz
X-Proofpoint-GUID: nBzTRHtpfq9j7RJJu5n4Mvfg954cGXJz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfXzHlkTq8FtpP9
 S6kqeTUC6GOa1gzjiZKptHnRvVMp/bf9Nz65ga2uEezqiFzrzdczavjSGeNQRm2s2L6McjMGyxv
 W4gG5tUZdYDTOsSs/36b3IsbSHyUE5g=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150037

On 12/9/26 2:15 AM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> Enable the PMI8998 fuel gauge on LG G7 ThinQ (judyln) and configure
> single-charger BATFET current sensing matching the board hardware.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
