Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796496706;
	b=LynaozcT//SrCx4LFxsxNhWWBI7jc78gNiNNuXrQ3dkE4zgtcXYAkknvySYGzd80b7Ui
	 k0MsT+pzTZba+8AdqLGwAELqLrA+6RgApKwFP5g96UKevff1gJ+i2BUNjTD/RTP8nqs+U
	 3y5hlA3j8VNpZ942B6lAjkWvP87qsUMnD/81KHlH5UqpT6khgMFR3uOpthsjQYaww9vWx
	 yFv/B96NQnP8ZaFgMfX3//cTP67DxG2hC8nXfZK8n+eJTTYnHzI13zlEUPI+4Rd2tI+/1
	 QA2jpO8JhLjyZrtEg5DZ4BNmpB9qwGvw8T7uahctoBGKKDrd/y9REkIQyHl0dXCYWJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796496706;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=j8GIgPpfZZCzAJ/LgAq6hf9+ASS1ZTaxGM4QkNYIvJA=;
	b=hmWml8N+pK7k5eFrQ5MbbC6CwhwzowZg4PlgBazgHHr+6wvtJM/oShOIkkWa+ncUKNWv
	 T9yEnIHI6glilGtpjZx0wKvLzo1LM7s5TMbuyYBkCpWFVmLqypUIxXEuHdooOI/x7gU3V
	 isCj0T/bRoZFRMJJacX7s8i8OoyUZwJeMunXGOV9rxJgMLuFhngSlsXf2Fijrb0GClDJ/
	 5LZIe/bJM+vhZ/vcbO7qpRqZnxCD1bwG4Bah7T+Tl1Ajxfn4LU1EYc73PwccWxVGW9w5Q
	 urba4S6MONTGSAGEUXd5rDuQSrtXR6iSo0uenEjzpG0B6ruj9B0nEu4Jq4EInpzXH1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fq0HSeL9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F9yHgRdY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54997606A33B
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 18:51:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54997606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fq0HSeL9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F9yHgRdY
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5Gn8TW3085591
	for <devicetree@vger.kernel.org>; Sat, 5 Dec 2026 18:51:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=j8GIgPpfZZCzAJ/LgAq6hf
	9+ASS1ZTaxGM4QkNYIvJA=; b=fq0HSeL9QmY/ShxVLQmioVZTuX3qhf0N/Gxg1l
	4/WIDOnkNGqP5FxPbyDJRE39YKah3mGm1YVc6s37CJcbSw36QyeLjU/NkwPB1236
	sd64aWhKz90aFOV9XFtEV6k2b3oH7qHHn0qBE5Iwo3oEEno9MeMz/EBpUwW7/xpt
	xN8vibaEmoUqAGkOKauyftlYSw0NlhJvBw9Gh1NWXXBrtRWPjvalLT7ZJEBssF9h
	Zn+pJYl0G9uA1gxnWOiPQVrlKyrnl0x2apbEP2+RHg0xWzEzxHbaVZFOws/YCw5j
	3Xag5Zv8sxwu2TV+XD7tpfNADdGm1d2TA0k5yMWJd6JwBVcg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbmwsuud-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 18:51:44 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94a92c98adcso115189485a.1
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 10:51:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796496703; x=1797101503; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=j8GIgPpfZZCzAJ/LgAq6hf9+ASS1ZTaxGM4QkNYIvJA=;
        b=F9yHgRdYDiGQSKSBxjVXOoc/Uf5WPH74E3N9nfXfcSqJG2ApKT3hL7lpT2n3tY+LgQ
         9B55x5v2U5o4Z2zgAz1hs1UPiWHQWXEE0t7rJlFOU7tckS4n302KjtvqScFdkdpidbTu
         2WY44R7z2EPtphd96L2qU9dlTu0erhH1zVr3ThvT7EHZ7fdaYvNl0ZfkVSnLQlNWmQ0T
         HLmMcd6gKr+PDSYRBq2cyOrh7oyXEM54LlmEQIKG328cHAdqk3CLccKym18miMY0LOcv
         fKIA62fNNS70oMgebrfBZbZC1h+AOgZ00hNo21nTZuancmlZiwslMJbHwwPfjb5CgQXU
         3BzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796496703; x=1797101503;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=j8GIgPpfZZCzAJ/LgAq6hf9+ASS1ZTaxGM4QkNYIvJA=;
        b=wbYhmXHvJazJUyMxvVpdbot1OgDVUKFl9zY64QhGbk4JGlcB1mU6avA1YsE4/d5IzJ
         4kBDUZVtqTUQiQAXNGRvxo9r8G0uo0GVPVM20KCHBanUCZYhe6P9eYQy5bpdR9b06u6+
         rFSR3zkehDsXU2xn5nmdxhseGuqIGAMHZAvjeYm87JCALqNJ1PK+ERDl74W9Be31nVq2
         aALfJ7elaCqaj88JM8evhRTslsDUsZlwe+djOFpm6aZ7aOi0+xH/6EOwXiZ3HYyMlRD/
         6uxCC84Qq8XDPHODBIx/UEvwOkSZHu9pItiZNRdTRl4+7gps/TLGwL2ZsqCJex+T03fM
         M4UA==
X-Forwarded-Encrypted: i=1; AL+hErEZj/AMwSLHJItZLtiBPMs1Ez/zP2lHxyEh4rDnyqthDVNGSMks/ugra5aSaCYSpv+WQfzFCwDhyb6k@vger.kernel.org
X-Gm-Message-State: APuU4Z+lLLVPQacX8B6t42keVYvfBJcqkylCET8Chuvd17OX8nvMVyDl
	52dNg4iqKrqAxGuKlmdzGtFNwxe1i07qkv1FXP93t0c0pjmHYS3l53ld/K7s9koV/EDHz/D+kmE
	mzGFfrnKHm+8ltW8xkrMOiYViLKfC7XxPuA2a0q1hDl50UDYk+xO0nS7h4m8XWBB0
X-Gm-Gg: AZFdTZfDPkIQyBlgJ5/vyg7jQNM6FdeGqizYjRuEQTN3BnEPCJYCTBuLlS4J+VLC/O1
	aLuUbErGkkX5tuPACWpeADjSfLaN1/Zqu0IspMgca6fEKgkTsyOXWdz0pQLwKos3+oZ5gswCcZF
	KbuG931WPnpFaVHHu5vZeLNM8IfETMKPIU0nhXE5/fUBPvDcoTRgoYRBjpu16rTPq2tz+tVCWnl
	c58D/XKhoaJgXZkatcf8fZz8eQ8ZlMD3Uca3Mesf//caADPRd6PRcBBpnxUUWplx8L6txILTaUq
	8HHMPz/EbfT6y2tYcOVYA4PFpaJ71EYvojKwpbPT6NtslqnfUIVDVcbVIg3wdpbQBo6KbC+25YL
	gLdtDoiUvpPWm2mBMkzO4OjEKNkakgbFCOEithzpTyJtPyU7QpK+K5+3QMyWa+w==
X-Received: by 2002:a05:620a:406:b0:949:3cfa:8592 with SMTP id af79cd13be357-94a722cc197mr1112487285a.17.1796496703379;
        Sat, 05 Dec 2026 10:51:43 -0800 (PST)
X-Received: by 2002:a05:620a:406:b0:949:3cfa:8592 with SMTP id af79cd13be357-94a722cc197mr1112485685a.17.1796496702983;
        Sat, 05 Dec 2026 10:51:42 -0800 (PST)
Received: from localhost ([2a00:23c4:e5c9:901:c496:8838:86d0:bc8c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25cdc0sm152967775e9.4.2026.12.05.10.51.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 10:51:42 -0800 (PST)
From: Christopher Obbard <chris.obbard@oss.qualcomm.com>
Date: Sat, 05 Dec 2026 18:51:41 +0000
Subject: [PATCH] arm64: dts: qcom: mahua-lenovo-thinkpad-t14s-gen7: Drop
 serial stdout-path
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261205-wip-obbardc-qcom-t14s-gen7-drop-stdout-path-v1-1-02b7dc78df30@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXNTQ7CIBBA4as0s3YSICjGqxgX/ExbTARkaDVpe
 ndRl9/mvQ2YaiSGy7BBpTVyzKlDHgbws00TYQzdoIQ6SSWO+IoFs3O2Bo9Pnx/YpGacKBkMNRf
 kFvLSsNg2o3Fang1Jod0IvVgqjfH9u11vf/Pi7uTbdwH7/gGXcmw3jwAAAA==
X-Change-ID: 20261205-wip-obbardc-qcom-t14s-gen7-drop-stdout-path-7b4187e104bf
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Christopher Obbard <chris.obbard@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2436;
 i=chris.obbard@oss.qualcomm.com; h=from:subject:message-id;
 bh=CRp3p2K5NXtQirgXKx1cfDVTjTPVqFLwVU645ETSspc=;
 b=owEBbQKS/ZANAwAKAWNNxPBocEb4AcsmYgBrFF09PW+9lvgS5CSr4OuBEae09UozZcMFiJV82
 MHtXv7GA9qJAjMEAAEKAB0WIQTxi9yLbCX5CqI9UXRjTcTwaHBG+AUCaxRdPQAKCRBjTcTwaHBG
 +AWvD/0XOANKawrCV0TPkQiMMqPcyG979XTHC7sBKSg5N7eqAbsVeDrLTS0jyRLhNNJeJ8ZjjSE
 zhHZgkOi/3q1oUHELxpWE+J8kDmL907bIPy6fYtygMuqGABus7QcJwKj36Cv4EG4bx43qcnwpf6
 wkq5Dgn0/o0F92Dp7Cl/hUvG+rXaLBTxRD5p/ZwVIXdz1fYe7ugiyZZpz80YWnrCyTRlIh6vH10
 0tuVJNHgLqpvD4K2qSb41fEzqa2hFDry3NtPR029iCUDKBymqtX7iRsiQH92dly/zuBeIfMTlLr
 VTTSxpOKAYCwbW70SMUjH8TGaSAoQxVa1lHDaYflSDgBCWV6iE/vfPcJK5PVYclHWx6vM0v2B3H
 eJ/C0Bp9jo+e86xhAr8VCVVB2YmLx2NSUDZ7ZMHMS9LYeXh9tkV2Llwwuvrt8pJHX5dzb/31QlT
 cbu+cyJZQ9aVByDxGs9HtXSVd4SvOKNps+E/OURcjc6DfNrM2q8glnnbMmLWF0UdaC4gOxR+3uf
 8WCEEpk7HsoqK/wiW1P1bqSrJPk7WpJ+e5J1WQRq984BvBup3W8UQl4WMDH9gyDLIkieytTnn/3
 bEWdkPqRSCzay0QFpy6nE/mICkHaXidB5kte40H+TT+Ew+oX1ddhd8AkISyQYwmUIdcFyvcsFLn
 kd2tOEsap9HgvhQ==
X-Developer-Key: i=chris.obbard@oss.qualcomm.com; a=openpgp;
 fpr=F18BDC8B6C25F90AA23D5174634DC4F0687046F8
X-Proofpoint-GUID: TiowkwDnpw_Z9yMRh7kHMkoFirnEaJLd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA3NSBTYWx0ZWRfXzokRi4Maovqs
 wfGYv8MCz8fEyXKbhGe891cKVvxWI7GTUQz8IqasZ3J75dg6vbpFT5adjJdLtqIbqQYT5peaJur
 4fuxZUgskrN1KNEBsNaU00t+76lcvs8=
X-Authority-Analysis: v=2.4 cv=ToJzFzXh c=1 sm=1 tr=0 ts=6b145d40 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=-gPCrFSG-BhTEBli1FgA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA3NSBTYWx0ZWRfX1rejaOahRe89
 mQ5g0iU3kttTDleW9WF/cYa8oDZhf2oIYSs0E1uMxmihvg31E9YbBNO6CDoxMeJBVduDVU7IvU1
 INyh+TPFlX72Z+X3C55yl4t6QwwXOaoWkgnsWFkhXjL1JSNoyErXjvteNlo6BzZEHI3zECpcSte
 CJGVwwxfRcK9NHoWTB/zKXHMmvtVVEwbb+LEwuZZjn2eAb2B7uCwZN87wkzbBcvLwQ+1hHCiIqZ
 4oNzfje4gGMJQIiiDB33SYsQtBrB7rOwK66HeOt8ymRwgPW4dv1hSjLm4dKujwtfhke1iVhdvy2
 TlbcmIrSMypSZiK5/w2gZbwxDB/GyoVlG3M0tLKgYqQ+KhZiAUoMx3pUoByc8Z8UZq1crPCDXpG
 uRfb5K6G1yXjnvSdLGaq2AKuLu62fiQy12tM1GHKW/yN4LK5ILmFa7rVScxymMAs8mhP+baaPmm
 sKv6fVWfz1Rq1DhpCuQ==
X-Proofpoint-ORIG-GUID: TiowkwDnpw_Z9yMRh7kHMkoFirnEaJLd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 spamscore=0 suspectscore=0 impostorscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050075

The ThinkPad T14s Gen 7 sets /chosen/stdout-path to serial0. With no
console= on the kernel command line the kernel uses the DT stdout-path
as the preferred console so /dev/console becomes ttyMSM0 rather than the
framebuffer console.

Userspace that keys off /dev/console then ends up on a UART the user
cannot see. The Debian installer, for example, detects a serial console
and starts the text frontend on ttyMSM0 instead of the graphical
installer. The panel stays at the fbcon banner and the machine looks
as if it has hung.

The laptop has no user-accessible UART so drop the stdout-path like
the other Glymur laptops and the x1e ThinkPad T14s. The serial0 alias
is kept so the debug UART can still be selected with
console=ttyMSM0,115200n8.

The patch was tested on the device.

Fixes: 300f5c59beb2 ("arm64: dts: qcom: Add Lenovo ThinkPad T14s Gen 7")
Signed-off-by: Christopher Obbard <chris.obbard@oss.qualcomm.com>
---
The ThinkPad T14s Gen 7 has no user-accessible UART, so it should not
make the debug UART the default console. This patch drops the serial
stdout-path from its device tree.

Other laptops that still set stdout-path to serial0 and would likely
want the same change (which I do not have access to so cannot test)
are the Acer Aspire 1 (sc7180), Acer Swift Go Pro AI (SFA14-11),
Lenovo Yoga Slim 7x (x1e) and Medion SPRCHRGD 14 S1. I have left them
out of this series; if you have these devices please do let me know.
The reference boards (CRD, QCP, IDP, devkits, EVKs), which do have a
usable debug UART, and the Chromebooks are intentionally left alone.
---
 arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
index 5d1d1baf4361e..b03b74ffcef9f 100644
--- a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
+++ b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
@@ -24,10 +24,6 @@ aliases {
 		serial1 = &uart14;
 	};
 
-	chosen {
-		stdout-path = "serial0:115200n8";
-	};
-
 	clocks {
 		xo_board: xo-board {
 			compatible = "fixed-clock";

---
base-commit: 286c11fc35dcd121fed499cbab4ca5f0dbc9f35d
change-id: 20261205-wip-obbardc-qcom-t14s-gen7-drop-stdout-path-7b4187e104bf

Best regards,
--  
Christopher Obbard

