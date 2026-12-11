Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998739;
	b=pxtJTEvfLW+IDtXafJSMOVesDmbke2vnmNXtTXxYFHWy63puYw8Q0cH9I2EKvG6QY0L7
	 mMENpoHvwFrBDu+OXTxdkWs6UzWRPHGbbyS4ITQn7k9cAC/f2o7bhGRuKV+44kD50QPz1
	 UqlWu8Ov/BjmlBpbwuccOI2J9GfslKfCZ5LsQgDbaHNSh+V+1eCsq2kd+i9kejo5YJ28P
	 J3LNc6Ti2XmUptUw0UYitI1HRJkFVBwpExOjmvjIFvVQe8pB3dULiby9i7PuvJyW5BqNC
	 2NSQMD/H8HSPn6Kr6TPYA4yjcAuJ2b3qyRbMvq+i/jkKvje7QDrzwAmU7W8ZA+jYiCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998739;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AEfTT+L9AbZ8O67vM2UPNj7NM/VIodnAh9xOjZC6iy4=;
	b=srEnsSqoNAz2bxThDB2DJ0XmrJjUIT9PxxfUQEjinHE8aSt2heL6eHFAeQRetUTqOBSn
	 YExvHXnFrGPugAKU19qa0yakWNCD5rj/YBqk28DU66ukErtTl2ZtTSBS7ugruPBNurlhM
	 /XupUeDlZtb8Y+Iw0KKt7USAlr03mIBGL7+/2qJiP2oKgWO6GAXJrir8HCuXD0Aekm0fz
	 49khaoppBiCQcVn9G5mvpUjWtO8FGNzemWMmoPquGcjhSjiSO6IIdg/M3K/EK/8qsNAhP
	 Q2g5rv95nA1GkMKGzSZle7mDcYe7Lsg2KX6j1Ps9yDoGxfKClQvTyE68sz1HL5Z5sMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YZePlnkS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T1+BIynM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49B8B606A33A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:18:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49B8B606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YZePlnkS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T1+BIynM
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pW9g3513085
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:18:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=AEfTT+L9AbZ8O67vM2UPNj
	7NM/VIodnAh9xOjZC6iy4=; b=YZePlnkS4IhlRuVGl0Si/+k+U/jlx1ju8GmSXE
	BwfoZHEwFODDV317hyZfaFyqcUlA7et0ar9WHIfwT2rA87+fuLckmw089pn+s+yA
	9+X93I/+YtZgK9JKmGNh5SnlCLDbrYAu1eDZDodTcAWckkEw0Fx97WmHZGfwDq2u
	/bFXu0JZCDmYeaAsyVlQj2OcLEazSTjK3ex4bMAnHtbCo5V5xbnxdrhyx2I4tXmt
	tlVmNTL+VXTJRwmF2ZpEjAMWkXy9y7VlYEugXHGxgv/GOEWJqVFOaSbp55Wq6ko2
	vcPSNi8oSs6JhtaFQIk44riHwBT0+Un1S3y7J31fb1q4SzTQ==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdbk66-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:18:58 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce14038fce3so585928a12.3
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 06:18:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796998737; x=1797603537; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AEfTT+L9AbZ8O67vM2UPNj7NM/VIodnAh9xOjZC6iy4=;
        b=T1+BIynMVa2RsqaIh+GMrgZs1iSKPT3lFdD8+6va7GnJ5A7ZO3UeV0oPeNBuJU61+M
         26A4pAzRYzjUHn1E54ko0SuNDrqrTXZYbXK27Kzjo9Z5aABBwjR7wS6xeRypgPFQhU6W
         syetaAs/6cyasXW0RnYlS52vhuMvLmoh42pGJnF59eCkYwLeIiatM5koH7wQMrbon9IG
         TOyGyH3B8CAhclELvrOr2Md3dIWmoVp20iymWhe1A+CUfRJ9j4iYg48dK3DnrC+yo5aP
         yEoByYtITXlscCDfLBRQZHrt3ATJ9NdY/NxulTa+vz3je3n69OjWGOEyI0+7pIDnfOO4
         JIUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998737; x=1797603537;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AEfTT+L9AbZ8O67vM2UPNj7NM/VIodnAh9xOjZC6iy4=;
        b=xxEPkw7RgQ1XIEyqV7Xv4CrKGNMUjGaGFOAJzT7NsfQXbgzmjs8g4eOLJGreVxNCH4
         /wtDnEEv5k7t33ZhgGsvT3pn3u7+kj1buUV7qvZ9XkQyoX32diLhKW9bDPsDz++HA7lj
         gOaDmsYfe3P11iLr2kntiIvPerdgKSWA9Vv66Ju3nCAxTINjaqRRWiG7OItnJaKxQvCC
         eNGKCmxegMOEwHhE/oCjs9c9fJyd1Nx3II1NkYxYYgS0jtqYqg9AZktc2aGFIyl1NpSO
         CMiXpe/ldJplXPbCt1wHcv5uRZli7iBWnccyAUYLe5lZYrUA4vfEsWyxXZvgPxwVvKZd
         ztzA==
X-Forwarded-Encrypted: i=1; AL+hErEhPpEE6B67AUH5vNKCCnsykT0dCPpSngq3isfyrL3g3Rag03h7ymVsU/YeUzPxsPRKS/N0Eb5mbq4f@vger.kernel.org
X-Gm-Message-State: AB4q+uEb9fCbvAo8QzqyE94A1lzK3+jZy3hWgxHz6QA46VzXEYk9cOOS
	O8hWpmc6Ugjms8qaumpD4iRbhh1p9ImaWKRyVwCD4KYpip8SCfqF9YkKAnOaeHOWPaHsuI48yBR
	CqDhMRVpEyzeYv9KjGy1p+Sxvl47O9k6gzZoPxfLFV6kfjEOb8HisQ+JGv10YdoF3F91fyr4R
X-Gm-Gg: AZFdTZe/jkaQC+vadtq2/Gd2Y4WHgleNxTVmSndmpA/QONpOIr4HYNCF03AkwizNOy/
	VXA4YTuEnhbgqruxOc4W/n4yKxksP62Py8eeDXLallWyf5YCwMueLql//DJ1ufvOXS9qWmcRNEK
	k4WKe+TUTTNtv+yN2zame1wX9O5KmQtjoCgi0kn6hRcCLzoN5IVgZ9DEYsATgnrWWTTgMabAWnJ
	+pVWZehjnxGs2opQ2DzEYhpYal9dhPMmWRff9ZRyx/uU+pO73W/ETaiHVtkRuHCAcn33ZARbNK+
	z87J3zTvGaVex6HIBfc18cLVVK2RMrmiIGzwH45wIB/Rd7ksAYkIWo8iErjT+y5Xid1L/6SFdvJ
	r3nsTu+YR8U4ATNn73BEOf1rew+UoN5RPNCYf+Tx2/wdNUg8N4EBVmGfYzoiWhgsYzgQ6AB1gs2
	oPVAAWLaSj
X-Received: by 2002:a17:90b:5608:b0:3a4:ca46:840f with SMTP id 98e67ed59e1d1-3b8ba6d34fdmr2119595a91.8.1796998735570;
        Fri, 11 Dec 2026 06:18:55 -0800 (PST)
X-Received: by 2002:a17:90b:5608:b0:3a4:ca46:840f with SMTP id 98e67ed59e1d1-3b8ba6d34fdmr2119581a91.8.1796998734935;
        Fri, 11 Dec 2026 06:18:54 -0800 (PST)
Received: from hu-manafm-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f19a1e24sm1897141b3a.10.2026.12.11.06.18.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:18:54 -0800 (PST)
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Subject: [PATCH v5 0/3] Add Qualcomm SPEL powercap driver
Date: Fri, 11 Dec 2026 19:48:46 +0530
Message-Id: <20261211-qcom_spel_driver_upstream-v5-0-0224cd457550@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAEYGHGsC/4XRTWrDMBAF4KsEraOgf9ld9R6lGFkeN4I4tiVbt
 ATfPROnNJvG2QieYL6BNxeSIAZI5G13IRFySKE/Y9D7HfFHd/4CGhrMRDBhuGCGjr7vqjTAqWp
 iyBCreUhTBNdRp63ivgYlnSc4P0Row/dqf3xiPoY09fFnXZX57XdVmeblhpo5ZdRqqU3Da9uW6
 r1P6TDO7oQj3QEfcsOzeIBGsC1QIOgkgCmk9bxon4DyAVomtkCJoJKq0axlXtfsCaj+wBdFZoU
 gN4UprZUGSv0PuNwLjjDOeLPpt+VluQKKaoVI0QEAAA==
X-Change-ID: 20261206-qcom_spel_driver_upstream-a5741cbe43ac
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796998730; l=5923;
 i=manaf.pallikunhi@oss.qualcomm.com; s=20260206; h=from:subject:message-id;
 bh=SN/ZBYqA1euB9d4z4cOAO6YjSKey+YmAe8VOHERuzEg=;
 b=C+Lzeq51qapHVVPha2P+o/b3QGyw7VWsr+CHUVDPGH8zbDTjZ6PIml95LBpyGdkCj9rTY23v4
 /bLkwYNH2J5DILYJDs/tthxlvzTi3ZV9Y/10f8L2R1ZnwKVMB1QBq3Y
X-Developer-Key: i=manaf.pallikunhi@oss.qualcomm.com; a=ed25519;
 pk=oZ3x9jh+FDyPwxHmCbyzEMQHMzKqrH6hUbbL7dEBe2g=
X-Proofpoint-GUID: YuSe9UOvDvDJc4NtvM37RjdfJbJfhF5S
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1c0652 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=_yJMo7Nwfqcq65rVBWsA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-ORIG-GUID: YuSe9UOvDvDJc4NtvM37RjdfJbJfhF5S
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfXzOee3VV0tZXs
 jFCVylHez9SsWc/okxHCRSKm4rDfiJS54Wli0ZDBeM82+0n8+xhIYzMKOo5lIBP0zoUKyRIFTzh
 qiW/XJj+IgFt6RMVadh3HbSlgvTyZlzypCYv28a+CSS714Q5U/tW80ItXeO3UfkeDVQ7ul/YMwu
 orcE2gIj3Li7fEiQsS37dGT0G2BhSJxiwwBZsaO8oQCVxO1iUt4z3I0VuqO6iLu65FRoIAxpQOe
 acsLdFeuC2S5y4TP4hArPUggPcg4AgXoj1Xq0kpe7Sf/uSJg95/iGjrYkZWMN+1c/e+jiywbufw
 8eDoJhI5axs+fdoJu3visgU93Ey/73zCJLpxz2fb9+3otd433pgKb6W11MZ5QKfF5OicGtfVOD5
 bGty5nBNrA2JLlW/BNeKmQxcJbCtQi4Y6+23tdSri9AUs2uABkiSqpuBxG1NtPABqZOMU4tRUAO
 tfUa3AIc+P3z9S4E5Jw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfXzDjJgBfyw1e0
 uNYHTwsB5uRXBu+wRS0NFvpDnh6fgBqKujaRAdNAC2uDk0DjjdgJ+oYf4oLwaI5RduU8vhd+fbp
 djPF1llEqXwWJtW6tchmXVmVRUJpOf8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110056

This patch series introduces support for Qualcomm's SPEL (SoC Power
and Electrical Limits) hardware, which provides power monitoring and
limiting capabilities for various power domains in Qualcomm SoCs.

The SPEL hardware enables:
- Real-time energy consumption monitoring across multiple power domains
- Hardware-enforced power limits with configurable time windows
- Support for up to 4 power limits (PL1-PL4) per domain
- Hierarchical power domain organization (SYS -> SOC -> subsystems)

The driver integrates with the Linux powercap framework, exposing SPEL
capabilities through standard sysfs interfaces. This allows userspace
applications and thermal management daemons to monitor energy consumption
and configure power limits for optimal power/performance balance.

This series is based on top of the powercap hierarchy patchset [1], which
is already part of linux-next.

[1] https://lore.kernel.org/all/cover.1793666444.git.daniel.lezcano@oss.qualcomm.com

Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
---
Changes in v5:
- dt-bindings: Added Reviewed-by from Krzysztof Kozlowski.
- Removed unconditionally seeding POWER_LIMIT1 for all domains.(Sashiko)
- Clamp a non-zero power limit or time window that rounds down to 0 to the
  minimum representable value. (Sashiko)
- Check POWER_LIMIT_ENABLE before extracting the limit field, so a disabled PL
  reads back as 0 instead of a stale previous value. (Sashiko)
- Simplify energy counter handling: drop the hibernation snapshot/
  restore and the software wrap accumulator for the energy counter. (Sashiko)
- Scope the Kconfig "independent power limits" claim to the SYS/SoC
  domains, matching the dt-bindings fix. (Sashiko)
- Expanded the commit message to describe the driver's architecture. (Daniel)
- Replace get_pl_ops_offset() with spel_find_constraint().
- Thread the power zone hierarchy template through OF match data
  instead of hardcoding Glymur's template.
- Removed single-use functions for freeze/restore.(Konrad)
- Fixed a u32 truncation issue in spel_write_pl_data().(Sashiko)
- Link to v4: https://lore.kernel.org/r/20261206-qcom_spel_driver_upstream-v4-0-168697736e95@oss.qualcomm.com

Changes in v4:
- Reworked the driver onto that generic powercap hierarchy API.(Daniel)
- Single self-contained qcom,glymur-spel.yaml moved to Documentation/devicetree/bindings/soc/qcom/
  and dropped the separate power-limit-controller.yaml and the power/limits/ path.
- Moved the driver file under powercap/qcom path and added MAINTAINERS update.(Daniel)
- Added hibernation support: spel_domain_pm_freeze()/spel_domain_pm_restore() snapshot and
  replay per-domain power limits, time windows, and cumulative energy across a hibernation cycle.
- Fixed two use-after-free bugs: dangling released pointer in spel_create_zone()/spel_probe()
  after successful registration, plus a u64 overflow in spel_unit_xlate()'s unit conversion (Sashiko).
- Addressed v3 other review feedback from Daniel/Krzysztof/Konrad/Sashiko/Uwe.
- Preserved fractional unit precision.(Daniel)
- Updated glymur powercap hierarchy nodes and removed usb* nodes.
- Link to v3: https://lore.kernel.org/r/20260702-qcom_spel_driver_upstream-v3-0-434d50f0c5b0@oss.qualcomm.com

Changes in v3:
- Created common power-limit-controller schema under power/limits and described
  power-limit-controller device common capabilities.(Krzysztof)
- Created SoC-specific qcom,glymur-spel.yaml file instead of generic one and updated
  description and commit.(Krzysztof)
- Used FIELD_MODIFY() macro at different places.(Konrad)
- Updated glymur specific domain info table.(Konrad)
- Updated all for-loops iterator declaration to C99 style.(Konrad)
- Fixed use-after-free bugs.(Sashiko)
- Corrected time_unit documention to reflect the logic.(Sashiko)
- Link to v2: https://lore.kernel.org/r/20260620-qcom_spel_driver_upstream-v2-0-a3ee6837c18f@oss.qualcomm.com

Changes in v2:
- Fixed DT issues: corrected unit-address mismatch and made compatible
  platform-specific.(Konrad/Krzysztof)
- Cleaned up bitfield handling: switched to GENMASK, FIELD_* macros.(Konrad)
- Converted hex values to lowercase and simplified array definitions.(Konrad)
- used devm_platform_ioremap_resource_byname().(Konrad)
- Refactored data structures: merged domain data into spel_domain_info
  and removed hardcoded limits using ARRAY_SIZE().(Daniel)
- Added bounds checks (TIME_WINDOW_MAX) and fixed time window RMW
  handling (preserving reserved bits + firmware notify).(Sashiko)
- Resolved use-after-free, replaced allocation strategy, and
  added proper cleanup in .release().(Sashiko)
- Updated time window calculation logic.
- Removed cyclic dependency, improved validation logic, and aligned
  naming consistency.(Daniel)
- Link to v1: https://lore.kernel.org/r/20260519-qcom_spel_driver_upstream-v1-0-75356d1b7f94@oss.qualcomm.com

---
Manaf Meethalavalappu Pallikunhi (3):
      dt-bindings: soc: qcom: Describe Qualcomm SPEL hardware
      powercap: qcom: Add SPEL powercap driver
      arm64: dts: qcom: glymur: Add SPEL node

 .../bindings/soc/qcom/qcom,glymur-spel.yaml        |  64 ++
 MAINTAINERS                                        |  13 +
 arch/arm64/boot/dts/qcom/glymur.dtsi               |  10 +
 drivers/powercap/Kconfig                           |   3 +
 drivers/powercap/Makefile                          |   1 +
 drivers/powercap/qcom/Kconfig                      |  14 +
 drivers/powercap/qcom/Makefile                     |   2 +
 drivers/powercap/qcom/spel.c                       | 903 +++++++++++++++++++++
 8 files changed, 1010 insertions(+)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261206-qcom_spel_driver_upstream-a5741cbe43ac

Best regards,
-- 
Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>

