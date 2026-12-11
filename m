Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999806;
	b=rZo1ErEjH4O0Setpv1GY0RK8xIPlSDlXUCO/gZagfYlv6JdfjWXppIa2gnlpEfXvXWzP
	 9DKtnk87tvMJY3gtZLgWeDIdhXVMK24rq4KbzBbCKBxTtOEXKut+WeZLc1EVe/WyVElE5
	 MsNuC5nkOxTdYZbu21vVXrf6thM6L9ItBB6aqF58kK9xP3R/gqUxwLiwBHQucbzKf7Xsa
	 SuzO4K/h8hXUnw2I+SyDgZ/xQEvkT7Nh2tog0x2oftkCyKJvon8/8DQB7/PF6ImVVhw0O
	 qUNMim8XcppgQkzcIHalRRAtBdzwSWj+Ny0zjJMc9Nkg4q6xq4zXlp9Fc6zjhOZngsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999806;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bPTmIpBcA1lwYKt+OnqqQuh/DAZq8JpvYd8NKFIPf0Y=;
	b=AKbvYSf6GXkdM6KWIykEOjKed8qS14o+4Tq4Hv9LYvbTXchXsqWBfDJOXoarlytY8lpN
	 Xe6GKht9xSWEZ/GwUQL49gEuPqsq2B0pqcOIFqRN3BqqMZfiT2+TesF/Cx5hbf7wUsPN8
	 qCr2ZaYKDdVqnMx0N5BPsBZO3OVlYZ3RqSa82yJ9tGHd9+quJTZaB/Q6R5bXPH5S64IkX
	 KauI7L78AIsZ+LoRggpjpts9Je5Vpl0qki1tRelWHbEZ1VVdm6SvUEiZRnOv2dCINLRrb
	 DMec3WfIvnU32gGsPtyhoAWKRRN4Uhnu1+drSHRmiior86lMveSEoU6eqiuBAJvPQ3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="V/cGKTKT";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RZDK1Y3o;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88AE1606A6A4
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:36:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88AE1606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V/cGKTKT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RZDK1Y3o
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p6j81473706
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:36:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bPTmIpBcA1lwYKt+OnqqQuh/DAZq8JpvYd8NKFIPf0Y=; b=V/cGKTKTR31JyF9/
	kqopv33wdH71oDwZNk7jryE0WGxQPgIZccLVMekQ4qwOML8q2mpGvi/l8qkbpOMb
	3og3BiYOc9B5XMhCBtgnucsl40VyP57liMhMm59gEaPXo3WUxhleTyGOT85HqKT7
	2Yqmbkhc0Xx3HJ6ML4e4H/yxP55c7ZhHFq37Gn89kzTmhhieVVVKa2FoQnWPygMz
	UGq4l9F4GNotX/FeXgsa0G4VjJXms1YUZTZYUS4cIl8+IZK/aSMhkXtsf8g4dMrX
	o/p9MFEqqz5I1DVrZC3DgXJ5g+AAHlJsi1PcXkic/fPLLSol8zzt8ANgFCAY273n
	9cMdKA==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf1n44-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:36:42 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5c9e0f047a6so54992e0c.3
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 06:36:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796999802; x=1797604602; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bPTmIpBcA1lwYKt+OnqqQuh/DAZq8JpvYd8NKFIPf0Y=;
        b=RZDK1Y3oovka0zX0vl9DJD4icAsk4PtIDocLlDAa0bxoDjdhvlxEh2JkuT9nHPqDyb
         VIk3RT5w/bl4sfehEG+rLCA6x7iCrCPdOyWjoQIVGj552jJCLA+0jvzfChlBD2RXGdEt
         Xw0nxLWYr3S85DmzQb94tqq9GLPZO2y7a5ZOFBgSh+2XNeML3q2NmXtw/nQ0oxPrCH6o
         CwewBiGqlq1nXde1P1ML6q7qx13BMnGVBqUtOfcI6cVnwL0YQ6/6Z8GZL93YQnoO/rQh
         VNu8SyI5SgupXpxi9RME9eU+UCeYStuSmucQlRSMrHHQpVtvyxO+oQLUykIU4SXFfZyQ
         WQSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999802; x=1797604602;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bPTmIpBcA1lwYKt+OnqqQuh/DAZq8JpvYd8NKFIPf0Y=;
        b=htR3VfreF9JIzryYysYUrL9i2Laoq7zyEZHMUvDj4Xaf+Q84JdORpz0V0FSLhPH6pK
         +bTGK26ELQtuQGFERKdsSQImSH7ohqla20NvAKXffF66nyqUMFJNb4MS44LNRGldQnRT
         w9MT+ZHUOHMPlWsa8Wz2MqfKQBz8tF+ryaogq75m12wiLAmKcHjbzCDpTVxWQS9dHiZY
         yyNuP+KgGLrM9Fe1o/n42S5+hlLZJ5en0595WsgSNqLOjG+hl7hbyeLQ8C0wDpAkQY5o
         3UgQkilO6OcYetPZN7MakjRBPJq76APo3Uds6aEON/XMneDL6eJOdlhqS4x442c3ke5M
         OPKA==
X-Forwarded-Encrypted: i=1; AL+hErGHNDlQEn4mLx4goqwXUUN7962rvEmkwSXNOwxjZ6m3EBPdLEBFbKzVcU0u8woXSAridaUca7B+JMQ3@vger.kernel.org
X-Gm-Message-State: AB4q+uERTJEUaE1UHYH9LCnUGTAQt8B9ZLttOSGdAVadDOC4gaVW3jZp
	nzp/3Q1X6GkMpmPYzlvesrjgqlo+cvcGdDfEXbVneViamrJMUtdemQ0GzVjCmtearzLbAKOx4jz
	kDkgMX0rZTHKaVg6HlTe8OwVuOKwfzNGjZZjGPleOKvjJnCGe17Ysy2w5ApsoYqS9
X-Gm-Gg: AZFdTZePjcKUKnKbZVXrzYKTALLnu6AP2ksmxWWnonf17QIM7WKFOL3eLN9uHcyBXtn
	e/VNNQ4PCoj020n3TE0PNHdg3rsMKJiQOycgvr4IlU68lNeWnMAde4eLq3vSxii30nsLzagxB4z
	6WmrfyDFgHi19iHenJWAYzIRzsXZGgIPjwmUAF/UJSuE3qlFArFk3JkaGNVMJoz8vEYCKgHouUc
	rx/VPl9DQYSJvtg0L3dR5FIz7CuypIiDMZUtVuhTUKxONWw4g16A71WdtiMD3XvxQlcl/bVLG4f
	4JlTCgyydfXXqizrhdurYMB+T9AeENNPsa6wvE6xm6g9np5bT3tbGSksUAucHjgs+we780s40ac
	EUPSHwEjb60FEINoF22Ml57Wvt+bafakYkzO1jiHx0oNkuvh5TkK0iHcvyyaL+dqz+1olKUU=
X-Received: by 2002:a05:6102:a1d2:10b0:7db:38e3:e019 with SMTP id ada2fe7eead31-7db7c20a60fmr717381137.1.1796999801737;
        Fri, 11 Dec 2026 06:36:41 -0800 (PST)
X-Received: by 2002:a05:6102:a1d2:10b0:7db:38e3:e019 with SMTP id ada2fe7eead31-7db7c20a60fmr717343137.1.1796999801276;
        Fri, 11 Dec 2026 06:36:41 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504a3c0a3sm560708e87.53.2026.12.11.06.36.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:36:40 -0800 (PST)
Message-ID: <7a1f3961-4e7a-48cd-b94c-bee632a084d0@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:36:36 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: mahua-lenovo-thinkpad-t14s-gen7:
 Describe WiFi/BT M.2 connector
To: Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261211-mahua-t14s-m2-e-connector-v1-1-396cd072727f@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211-mahua-t14s-m2-e-connector-v1-1-396cd072727f@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1OCBTYWx0ZWRfXyhBvlwoeTv+b
 qJQync6pvC8JTy394KBy9hlM1l/JOyLK4TQOG8M4HXqAEcS8tBZ708uBouPq/PU+9nN68SP3qCq
 iDYS90wdyZ7GkeXlOgHCKUvxr15UglE=
X-Proofpoint-ORIG-GUID: ycyjN5xNNRXH4IIJ98l5uY9sYuqLkXHA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1OCBTYWx0ZWRfX9Yp3b15ggusP
 3tb4hOBDZ1m3JZGFuuD04nSzOvIaCndTMfhrsv4DNbNnNWtvFAV6cRY6CQBRiIlv/0tfvyNu3e9
 4JYmdY8PF/WYuH09GxcG/zBPK9Jx4pfIrBnxqIM/+HFdQMLQTeWZfEZHz4tDhgvDC38dkaM8ZCf
 04j8WchnrF4MNdFUbkYzq61VjZTpSu593TEHWSDffx83O9xkZxITNVpBdmB5KX0F2HknpBp6XW+
 9d3XJULECqLqQ2w5Y60KaBBHbwfUUrCkGF87t0nwRtUSGjSyPODlzXdsRSMHi9yoUxdkyOZycuT
 VLBzRXKMKvrfNI3xWE9Foug5ln3gJQTc+QWrHQ5MO1/0sbKf0tSF4sxOD7Yc/mKTsd4qkH6vKw7
 hpdRm6K0mC0QjJgzEjSDD+VoBTnmVklirysCHs/qBCI25q8TTwTL4LddX5nup/tuYdVeLhyov+o
 8zYb7B/Ykt9WeQ6kZcQ==
X-Proofpoint-GUID: ycyjN5xNNRXH4IIJ98l5uY9sYuqLkXHA
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1c0a7a cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=a_TiOLde5Z6pRBcrM_UA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110058

On 12/11/26 3:02 PM, Abel Vesa wrote:
> Like its X1E predecessor, the Lenovo ThinkPad T14s Gen 7 attaches its
> WiFi/BT through a soldered-down M.2 1620 LGA module, wired to PCIe4 and
> UART14. There is no M.2 Key E socket on the board: the module is a
> shielded ~16x20 mm can soldered directly to the mainboard.
> 
> Describe it the same way as on the X1E T14s, with a
> "qcom,pcie-m2-1620-lga-connector" node falling back to
> "pcie-m2-e-connector", instead of modelling the WCN7850 PMU-internal
> LDOs as board regulators through the "qcom,wcn7850-pmu" power
> sequencer. The pcie-m2 power sequencing driver now drives the
> W_DISABLE1#/W_DISABLE2# lines and instantiates the Bluetooth serdev
> device based on the PCI ID of the WiFi function.
> 
> The PMU-internal LDO regulators and the VREG_WCN_0P95 supply are no
> longer referenced, so drop them as well. As on the other boards using
> the connector, the UART Bluetooth now runs at the hci_qca default
> operating speed instead of the explicit 3.2 Mbaud max-speed.
> 
> Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
