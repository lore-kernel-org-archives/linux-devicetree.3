Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599529;
	b=WBzESRIYfE4IblwJtqQKlXnirnr9CY04xc27Gv+6u/m3AfyV/jizbUVaw5kpRkfNEzOa
	 D2QM5KIC7/wSq1AC7O+q7Zo61dBbqX3RxLecm59QVUP7nwgDqLEsdEBRv3OBC8UsQvuyY
	 k9u9iJrdNKgce27vhIvfpLL76NlQOWxJNOxV/um6a7J4EWyzr9++9UGO315/OYlTRetPZ
	 CykC8EwyPUCHKzfWV9CsGbl/n50C2HNQu2McmNnat4tY6v9nDoc7VNDIo5y+byD2Ah6T6
	 GvGql7IOKRQsqFlrA2E7DuRhyRVy0pbIAeXGHyFc9XImPey7K0Gd6+qVnABjF7gV+BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599529;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ChQFBQ+BvorecfkBzH8Kfv1MrUwcsXYdcui0wXhkAuM=;
	b=J/OMKzVQgoFg2F8HwkyiSkyadvMq2F5UCLUgN/j/nbmcQf2RNtS5BrI7GSg+t22bgzgu
	 F9NWzk80U4e0qycbfRYngPoM9EH8dOft94JVliRGTFAaKeIYHulG5/g3RGFauKNOqhI72
	 vyAl/rXmczLqSomKM2815fl/uoZYUfvHjo6fynYivguqS5gLW4VefKuAzA/GpiFyW3JBs
	 d5Mxd4BWz84oUJJRmLH4L+yAKLtQ/lEpwlsb7TbY3BvRxSwvjRSgJK4hAS+6Q2H44INtt
	 Vv7R94Df8VGwtX6z45/MaWOft4IUKe7rdDXTRY3pBH69w5/N4Y9zTgZCujXE7WOJeJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SHI77dR8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i2VedDw7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9660B606A68C
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:12:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9660B606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SHI77dR8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i2VedDw7
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfees471342
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:12:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=ChQFBQ+BvorecfkBzH8Kfv
	1MrUwcsXYdcui0wXhkAuM=; b=SHI77dR8P0LES4V2UpO8YUv5PQbdhw39z6UQgB
	0P6Rh4+zP0WRF54dj0jFxArOsKyjfJsFmr8rznXocGfogP/z89XoZ6V3IF8vYHha
	mNcJWUh3+IvHxvGzX70BQIXBObYWZ3/GmBABnBSYv+g9GHHnyZYH71h4fZtQrNiD
	p1rkNwmuYZySy/ivDyMW3Gu4nxGnmyNVFEwdTd6VuwrGJ+XI+ss8hBLkNAa66jYa
	PXe81EHauPzq4AJxmT5hF+ex75Pg92CjancMXWfO6lhVEZnKMRWmRBbeltJ9V77L
	x4EHFAMDAgmQQtlOjHlh4124Ju489L9+plQr4MQUeKCHSW9g==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjpa443-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:12:07 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f02c63901aso19309385ad.3
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 05:12:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797599527; x=1798204327; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ChQFBQ+BvorecfkBzH8Kfv1MrUwcsXYdcui0wXhkAuM=;
        b=i2VedDw7WdUnxz/9kZLt5auZoQ14vQZGKitDglkSO9QIuQ3Z9lOXJ0QvYUyjNFoKdt
         zp7+77ziapX8lnJ6S8XVcJE+fWIVugxoKHKQ6S0qEFAFqgt90ZwNsflv6ZAC8bg4jBSy
         XE4Md7IeeUoGmM4rI57usbYk6ngXyFVeJWHFRLhwkcj4JMuE1l0agXusUuqv76eBA4/0
         xJXfTmr/b3xOHQrR4hvZKF9+vEMqk5PpUeZuIocm0Rpt84GH/GsMRNp99AkO7L2Uer1V
         cVcLQIJO0+Ggi394iuFtB7qRDW5lZTGQl9V7yIxGFMBX7WktH58Q+AZIprIIcteipnr8
         2I/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599527; x=1798204327;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ChQFBQ+BvorecfkBzH8Kfv1MrUwcsXYdcui0wXhkAuM=;
        b=pqBeVX/Op+VKWN/Oa8DP8Q1Cv9KPSZIJJnO2q1iCPIv+mtSx2sXH6CwjsaGWfNzW50
         pV1rDDnEwF2NE6W8eykyFofaKL6oS+l5n/16tRMYZGSHYyRY2eRQA7oFRe0Sn4top6fR
         tptqaDHBhXy5xKKTzf3gnvERGQeEEhbjiaHWCoYoMEwa0ttrrYQVAJgGqzaxD8FRyS/g
         qBuVT325JcdtfkMcYlSE2PN9d+gEJGI+6L+Du1pzfqbxHYT9lOE4XzemugA5WS4/AQBO
         vY2UzX9IfMPRDvucxcokv7m/OyqHRkfZauCsAT3a/MgO8GA81dmJCFF7hqXHswYPVecQ
         2t2g==
X-Forwarded-Encrypted: i=1; AL+hErF2MTPEZD8H+7n01MX+aQkdwzn9jqlx+Pvsd0ylKD0AeLfGOPi0BdAACBd9JG8JnWyLDhOxziipDZlF@vger.kernel.org
X-Gm-Message-State: AB4q+uEDa3g5TZJKx7JYrwW8Rb48vSLZqoBduRcaBU6U59Av/+tFgYvb
	LoR9tJtLZWWVWPCBDWzRnUX/0hQqCtCh8C8l0D6e7te4qh/n8TTinsBNdBOWBvrB9oGz1uF8UkE
	Qvg2hbGWQ7/qIACudkkgS1mqGFZei3+Vmktmw4Izvu0iokoIBHB2poYTYCoSur2r9
X-Gm-Gg: AZFdTZdz7itdjagudd1i+B4ggP1B4GLUYcSXXiumbvxYgmvGzC4DGPhxx3aP/xDjLQj
	Qm1Qdv4+r2N9nv2Fd4Zsf/7H2gkqjGw0wPKq+gG+EQRzLKSEZ19khj2BB9x1FrzsL+l0gvoqdXS
	KPDt/06LYFEWzqLSuU1nKmTVQ+0HAKNREMXkoDGN30GTgOEvMX4EHjAjaFSa3BFDzhofIXp5iut
	eeS2IOVD7LLGDg7a/4qhp2YO0+Gp2ofjZpxyUy6+T4zBMr1M7Trxilvr2BXIBEJ7H4+yDtgTc2k
	/X0KcWXrq+ONjBgTmPdtQO6CZL/sC2qmxrRG27wPoDiBpBLHF7/v8RzlzE9C53eP5+2uciypqdC
	TfYR1SYvZn6qiFnc4L0IoSkM4R5HBxP2WEciMFuVg9krDSNZ40JyRQ138ZqT3xjPiBLkpACOyG5
	0HwfZ6Ak99eRRvV1VdHxNN
X-Received: by 2002:a17:903:41cf:b0:2f5:3ec9:4c44 with SMTP id d9443c01a7336-2f5492a28admr50497475ad.60.1797599527031;
        Fri, 18 Dec 2026 05:12:07 -0800 (PST)
X-Received: by 2002:a17:903:41cf:b0:2f5:3ec9:4c44 with SMTP id d9443c01a7336-2f5492a28admr50497095ad.60.1797599526498;
        Fri, 18 Dec 2026 05:12:06 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f55970114asm31724415ad.74.2026.12.18.05.12.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:12:06 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Subject: [PATCH v2 0/2] arm64: dts: qcom: eliza-mtp: Add audio support for
 Eliza MTP
Date: Fri, 18 Dec 2026 18:41:50 +0530
Message-Id: <20261218-eliza-mtp-audio-v2-0-d2783c6eb803@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIABYxJWsC/2WNwQ6CMBBEf4Xs2SVtUQRP/ofhUMoqa4BiC0Ql/
 LsF48nLJC+ZeTODJ8fk4RTN4Ghiz7YLoHYRmFp3N0KuAoMSKpVKCqSG3xrboUc9VmwxEyIpS5X
 l+zyHsOodXfm5GS/Fl/1Y3skMq2Zt1OwH617b5STX3s8u/+yTRIEpHQ3p1JBIDmfrffwYdWNs2
 8YhoFiW5QO8HMxtxwAAAA==
X-Change-ID: 20261210-eliza-mtp-audio-8003bb289499
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797599522; l=1923;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=hoBlWnikVSXTz3smKuF9yHVh4dQaYmN/seh7DNMKyek=;
 b=y9ieDCe4w9jnffPbEFxUJECoza3SstyVBBGy34ZZa0znLp0qpzExbHKae2/tQrcjlaOqTUcpF
 tm2PhGpDLH5Ch7/NfqN9lTs9j/Y6qT70zCuxLPuaqkWnm8JkakVFsxt
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX3rvtRyqF03A+
 ra6JxoeLP6uM3q2cBZjqnxeBSCao1kcrLeHSFR2vuEikFKAK4OeK08yDw4ePgaqrZD3BXIIHOqK
 GHAxsQ+S+DgObECnLAeFYoNRs/U9TIw=
X-Proofpoint-GUID: gx3Q0yjUpon8yXmAO026cq0U0N3jUvTp
X-Proofpoint-ORIG-GUID: gx3Q0yjUpon8yXmAO026cq0U0N3jUvTp
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b253127 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=hx-wbkGj9jFOcuEboEoA:9
 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX3aXMU4SSNJU0
 f27ziEvfcM8cVLmkAg1kxHkdR8PGFJV5jebkABrPA7oBgbHlwUZ9ugqbXVWMFo0GNAlWzrsFtjA
 nQ0s7UgE9J56S2PVcfw+vOPE8NtP9X2b/GQSVjoYhEWmxKrv+J2lt6GLav+J65FOD5e5FNptVmr
 iQq9J1FBXGo3uShurRSAddLS/Iu5TWRexpn11P2ttUpqFNjJeRlp2kx+EcjWgvgvaibNDcRCYIW
 cy+9VLTv/A11/0DtknmoBx/saC/P1ydE96DGndBBONidxqcHqPRmz85gUzNq+9e+3fsH37uX3we
 nRcGKxbq3oFWAQs0L5iwTCKGOo3P5WggxpYHjj465DRwvyUst1qVmKlGkL1OF/8n/zpoiCGuyHo
 EMaDyhBbeabFWr+ybSbUTyNpoG/xn/CEnz8rXVLdH/dJ4AaVPieI4CnirwmeV35ySXPUZGOkUxi
 RRvTlw7Op9nBXd8lU9g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180052

Add audio support for the Qualcomm Eliza MTP platform, which
features hardware similar to the SM8750 platform.

This series introduces the necessary device tree nodes for the
WSA8845 smart speaker amplifier to enable audio playback, DMIC
for audio capture, and WCD9395 codec to provide MIC-BIAS for
onboard microphone capture. It also adds the sound card
configuration and audio routing required for playback and
capture.

Additionally, this series adds SoC-level device tree nodes for
the LPASS RX and TX macros, SoundWire controllers, and LPASS LPI
pin controller nodes.

Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>

---
Changes in v2:
- Fixed issues reported by Sashiko.
- Updated interrupt handling in SWR2.
- Added backward compatibility for the sound card.
- Removed redundant WSA pinctrl configuration from eliza-mtp.dts, as it
  is already defined in the base DTSI file.
- Link to v1: https://patch.msgid.link/20261211-eliza-mtp-audio-v1-0-6e7cea6ce035@oss.qualcomm.com

To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org

---
Mohammad Rafi Shaik (2):
      arm64: dts: qcom: eliza: Add LPASS RX and TX macro with SoundWire support
      arm64: dts: qcom: eliza-mtp: Add sound (speakers, headset codec, dmics)

 arch/arm64/boot/dts/qcom/eliza-mtp.dts | 233 +++++++++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/eliza.dtsi    | 160 ++++++++++++++++++++++
 2 files changed, 393 insertions(+)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261210-eliza-mtp-audio-8003bb289499

Best regards,
--  
Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>

