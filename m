Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798730436;
	b=rs8apH+th0aHY7pAHJFOcqLbVxQdBN5pm3/YSRDYbIJknXIZe3Vn0N/9LLJlRArqZjel
	 xxt3UzGKRCNpWe0bhJC/sQ96RcSKlIVRhy5NaDQzOkul5rDfPOf3/3zg8nkr9SO0aVu/I
	 81PWF2qM99dEYw0JV5bP5qUX6UCwVaCGIRAMfMkcN3SfPR9jB5jMHnhcf2LIqpcdrBLQN
	 VB6dhfoiFN+YrySfg2YoIs74sDN2RoIWKELqapsjrdMhAamjRb/Qk2hkJitEHIRcrxPkM
	 8rQ2d/LX7m8qUnOkFlv26dqclwHPL/jW5JbXodPEWgoIyjmTUQmKG/JpKSvxoKd5w3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798730436;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yekhcpGn2RI8/pPXi1hlFXTux1rUdS4Z1ZEubB07jpU=;
	b=GDDOlt4YJF76hOMYF02msmMIhfDL1Au5o7VjnVc4YxP/vzoRbZrZcBA6K18yGvsCGFxP
	 7Of4sA6Pc95bA5sTsQnWdmJxzczrtz5qaZ+OuXl0sx5h76M+vDOQGpV7z1oIv2aGB/rV5
	 LceQtoytqT2Vf4pfH9HLmlxjeY2tq9Co5WcdfPPwpgBlKHCkuSvVDkFwW1BtT3b5mDNsi
	 X3KySevQWm7FzMJeEnF5HLREgt0are6VtWbu2Rr/p8Zay8aV0XrEANjqzPVFtirjQPzk/
	 vzVTM3IK9wPedE+rkH+tTBfaLa6SkFCY2p+5uIJg4qVuXbunJ3DEmOwkmGKkkdoE56g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TwltBfP5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=elPsI9uD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27340606A684
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 15:20:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27340606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TwltBfP5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=elPsI9uD
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVCft9F046446
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 15:20:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=yekhcpGn2RI8/pPXi1hlFX
	Tux1rUdS4Z1ZEubB07jpU=; b=TwltBfP5xCBZiUic2H2IhJzGRB3KRuj/JuVZAg
	eqXWH4YYURLT/A/Iao42fejus5NCKm81qG7b/9yfXW/WzZtQR1t9zkOe8AVbYMaC
	SVeXpY3oDAY1fF/AFI9xFr6fb4B5uJp2VaMYsyEKPrHakHt2xx97/b/N52SilqcZ
	YW1yx2+sn7iZ9UfE68CW4zZmwv4FF5do+MME3GmmFYVY3Y0ZsOfDMGBUFsqtI9r0
	E+qnoEqdKfIcxphuyV1a2L2zpd2kL68MBa8DNW1cUXJEmpzCDjyOj+eET928Ep89
	uHb2teXQhbWtzkOoC5+rUl4Y4zR1a2o0T0F4Xm0UnoVm0fQA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwdu41p64-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 15:20:34 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9531f865af0so1442075085a.2
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 07:20:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798730433; x=1799335233; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yekhcpGn2RI8/pPXi1hlFXTux1rUdS4Z1ZEubB07jpU=;
        b=elPsI9uDyjbuwLfFF/C6+efOaRfr5Mwy2Qo75tAXByjQRxAHxJLdksRvzZmJWyG7fJ
         umFKXmhUhzI34OGmWW3RH+80juQWG/CBCxnITo2Ag+ZC5uA8e3PrWwMyR3eFb8srdNCf
         o+bg7EgXTeRwd1UWReaxeqey/P7WufBKub9M7DFCgoyPRqa1fKv1naZpbL9uPap7AobP
         Lr0tmQq+QQMahNeHhuTQrM0jfTSYASK7JLwTPEjjnrXdVMuSe962bTwKnBowRZ8Cabhu
         +E71DpnUJxe2PwUfEVmxHOP3m/qm+NAUg2YYpe5puxi9R0gO1b76GXia9ftiHEdjFbNX
         xMzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798730433; x=1799335233;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yekhcpGn2RI8/pPXi1hlFXTux1rUdS4Z1ZEubB07jpU=;
        b=V9SNv3s0oqIyrUrHBAaNDViR1pcziMP3a0lbr20pLsHhmSFJWGLbiUmX9oiTKjPkYg
         tJS8EXQksgjE8yPK1Y/zOjalq9X9Clt9n4RmsxpWlfxX10PmOUtgKMYtEiD3R8fF11MS
         RdWlllvuvdr5HGQzfzrrIy+pbiyHupXZpuqu9yN66hDVc8N84C9JSVrG5WeZ/wQSNk5k
         ZJrp7WYBHh9vM8AQC9k9ZKsi06ojTNVU91ArHXdnaVpxCcLcR4VDykorhdtVPDMWmwm9
         l3xSJv/EFfVcQgDvmYeoqMVYvvUDtoETwMuk7pynRP6N9wdbYIkS7OqNfqFci9B/LLBo
         ofCg==
X-Forwarded-Encrypted: i=1; AL+hErHZlTGXo1/p6tjTjCwq2WuYBYKnnoxY/ZAuGdBkQ7sP0hNP6q/ZAKd0on9lxbVdKse3wFDx4GFnfw9M@vger.kernel.org
X-Gm-Message-State: AB4q+uF64NeL0uvbH195BwAW5IlhZVdQN3l2wYBm3yL6oIobWOYj2ePe
	cgzBzYbuhWPfVmhpPD2BuW+Rek7KZMtVqiX7j4qooOm7U7CG30bmdGC94477kEMBCUW4qduoGBK
	0VEYQ1wi28Q6mXT5LCQ0Y/3QyWnc4P4TNMe+v53fvKq9hLPrxF5BCCRJEDAazi0Uo6X5Fh1RH6h
	k=
X-Gm-Gg: AZFdTZeRRGv1bUwWN+lclObK1dkUhHGDzmrRNdLPS92rlbBbESx2B2eHMcgc3fJ4X7t
	HEth22v/OhcKscWEIPJSFcfxQ+onkTfcu7MHDphqeOulhxUjOCVosJkWd/fn3LkHrMLcNJB4PeD
	nzW/M2PrUVvPBfRfv7Uv7Lzin4/43LBqfTxTiTyiErF7OxjaaPn3mM4hlkdr5/yhavMWzsF9Qmm
	/8zDCtT1QcghV4PjwABLPjAhmOsVsTyR49XKl3rtWz4WwIsaSxtvw5RpNhGd6vVOJwlZkVpKmGC
	gMWmnQdO91XtVyT50sI4XDY5+dBA9LV82g1bZBxqcwV3TtmDbt/6gg0IZHcjGThzi+mEicQ3t97
	Oq99Ot5+Az3UWOx7ufG6UcAovU1lzpX7FF6Tli9gxK2xioWLdlRCrF5uwxGuOII5KL5Gl4/ynOf
	XoWIdzwfLWxHFZzU8ziVB2mjrtwcq2g6uNfj9NtZ+cbQXDHGZe531Reom/CDFyUpKL9uJgpqC0
X-Received: by 2002:a05:620a:4628:b0:94c:b7c7:dba7 with SMTP id af79cd13be357-9562b365ddbmr5011345385a.55.1798730433152;
        Thu, 31 Dec 2026 07:20:33 -0800 (PST)
X-Received: by 2002:a05:620a:4628:b0:94c:b7c7:dba7 with SMTP id af79cd13be357-9562b365ddbmr5011339785a.55.1798730432636;
        Thu, 31 Dec 2026 07:20:32 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3cb86e62c4fsm22841631fa.36.2026.12.31.07.20.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:20:31 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v3 0/7] ARM: qcom: msm8974: enable HSIC controller
Date: Thu, 31 Dec 2026 17:20:13 +0200
Message-Id: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAK5yNmsC/3WQy2rDMBREf8VoXQXJenvV/yhd6HFVq8SxY9mmI
 fjfKzslaSHdCAbunBnNFWUYE2TUVFc0wpJy6k9FsJcK+daePgCnUDSqSS2JpgR3udNGcTxnh9u
 cPBaSOm9CDEooVGzDCDF97ci395vOs/sEP22cn4sRznPJmm5nj6imehbEsBaGMiO0oc40C0e/6
 908tKbi7tmL+TYNKYDFxlImiDUEGG8W9tRcmy2IS8Kx70fAeR6G4wV70JoErqLaculmdTZDuem
 6NDWVik4RClJLb+tS0DtqpOWKSaq4MUKoQEBIj7Yl2pSnfrzsWxfW9vH/Z10oJhhENAyskjHa1
 z7nw3m2xy37UJ6dudR3zp8FHpy6cCIBH7kMnDn3hLOu6zfE0WG0CQIAAA==
X-Change-ID: 20260810-msm8974-usb-hsic-561bc9dfd757
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4120;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=X85CiGQopoo4hW+iFNUSddMkVqWo0k5QybdWB0MwLI4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrNnKyO6wQ81du0512rBadhZpfC82kMWm4nai0q
 GBcjfIKj2mJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazZysgAKCRCLPIo+Aiko
 1dalCACgPGauBg2Z5cFfeoXq/Dxr4X3qYaWYmEoI2M3KnSoHxRH7uPLojEpQb8aFoSkXB03WHsa
 nV6fITcyRm/JphzHD9eo/4Sr2BXh0koGrRpUXpMIWrkBmWkudxD6wgt+gPhR1Opl5BRLM5AXfmv
 vX6oJyPB51qpTg21SpQNLtSHjYe7niPdLG9Yl1M8aquzLHaIY2FvmQqD0LPOVS1E4+EySeBCRIy
 6d+FfLTmrKGg87vziZz4/XpmHcKb2GEpSRgidbqrx2+jLR0uLlPSfOfYqgPeJWreR/TdEQtIRWN
 aO7jm7+ETF6jFWbN33FzqEjYbnZPafucxcyIV357gxG7zXpH
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA2MCBTYWx0ZWRfX7rFP2o1jXdjN
 HUobg9Jy9i+g4DAh/E0Tw15O3Ya2e7NvB6tOobCw71WOYykYKyiJvTXX+E/DStnlgWm6Wuqmzwq
 K7k5UiB4mbgk85wSuigc6BnVOkKVND0=
X-Proofpoint-GUID: U9qK_lk_1KgTU3HYijocUO52yPOOfRh3
X-Authority-Analysis: v=2.4 cv=dPYzC+Zb c=1 sm=1 tr=0 ts=6b3672c2 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=h25W6sl6mdAHjEOAi_oA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA2MCBTYWx0ZWRfX7Fl+x7DJN9h8
 EZZF4+Gjm7J7zYqZc5SK0LWnT9BV9HztUCi9iPvPzoQ+m9B2mtLqcJ2IRSrzh0i6F+TJwGSdxF+
 O0IXs2f80A2JBwE189m0rWxzJqmeZW5TbaiZAjmBdtDbkL+mw8ddK9+5zQJiqbu4bNHyUIotcRF
 GlK47oEAeNpOUKcIkMfOY3GNj2VH3239rfzFpVrNZ67zv6kVIN/xmUnX01Wv/Awzzgma0PDabYK
 JazX0R9qcgAeuvXB7K8WDXzyxpQeYVBWkxhNiLvlDmZzK+f6dVx3MT1hdPWtd/eatrFCuMtrf8J
 bguGA9KIciE2mK4siqVk2fRT80Q/T6L4XGPiMo7XT2mSMzT6JJG0CJ0IhEwOUkiACVZ9VUcsQYP
 LnAQSVJxxyGyWx6zXKpPX2AccKUfT/Gn1gmVMakwRoCUbl3J50D3ydBqUbVRnIFAI7hPDT/C4bt
 wghtQdsdVifez9fi8Gw==
X-Proofpoint-ORIG-GUID: U9qK_lk_1KgTU3HYijocUO52yPOOfRh3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310060

Qualcomm MSM8974 incorporates a special version of the ChipIdea
controller, HSIC. Enabling it requires some quirks, which were not
present in the kernel tree up to now. Wire up the controller on MSM8974
and enable it on APQ8074 Dragonboard.

The ChipIdea changes were split to a separate series, going through the
USB tree.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v3:
- Rebased on next-20261229 and on USB3 v4
- Described the hub supplies: VPH_PWR as vdd, S3 as vddcorereg (Sashiko)
- Added Fixes tags to the TLMM binding and HSIC PHY fixes (Sashiko)
- Dropped the gcc-msm8974 use_rpm patch (Sashiko)
- Link to v2: https://patch.msgid.link/20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com

Changes in v2:
- Rebased on next and on USB3 v2
- Moved the ChipIdea patches to a separate series (Krzysztof):
  https://lore.kernel.org/r/20261215-msm8974-hsic-chipidea-v2-0-0e15b4f3ce6c@oss.qualcomm.com
- Dropped the asynchronous wakeup interrupt from the driver changes (Peter, Konrad)
- Dropped the TX FIFO patch, not needed for HSIC (Konrad, Peter)
- Attached the GCC to the CX power domain, added required-opps (Konrad)
- Link to v1: https://patch.msgid.link/20260810-msm8974-usb-hsic-v1-0-e5f93ea76ffa@oss.qualcomm.com

---
Dmitry Baryshkov (7):
      dt-bindings: pinctrl: qcom,tlmm-common: allow functions on the HSIC pins
      dt-bindings: clock: qcom,gcc-msm8974: allow a power domain
      phy: qcom-usb-hsic: do not run the sleep calibration clock
      phy: qcom-usb-hsic: engage HSIC mode from phy_calibrate()
      ARM: dts: qcom: msm8974: attach the CX power domain to the GCC
      ARM: dts: qcom: msm8974: add the HSIC USB controller
      ARM: dts: qcom: apq8074-dragonboard: enable the HSIC host

 .../bindings/clock/qcom,gcc-msm8974.yaml           |  5 ++
 .../bindings/pinctrl/qcom,msm8974-pinctrl.yaml     |  1 +
 .../bindings/pinctrl/qcom,tlmm-common.yaml         |  2 +-
 .../arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts | 28 +++++++++
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi           | 73 ++++++++++++++++++++++
 drivers/phy/qualcomm/phy-qcom-usb-hsic.c           | 50 ++++++++-------
 6 files changed, 136 insertions(+), 23 deletions(-)
---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20260810-msm8974-usb-hsic-561bc9dfd757
prerequisite-change-id: 20260810-msm8974-usb3-8591395891b9:v4
prerequisite-patch-id: bce8e32357b2fc380994052b36c5ad614d3c7317
prerequisite-patch-id: f48295d680915cfb21d29653a462f024c69860e0
prerequisite-patch-id: 109ff819c0c46ed02dac52641e7b9f4b254d09ed
prerequisite-patch-id: d039e6a5f6db49a6304f29b05879238863f2ec24
prerequisite-patch-id: 752f8e13ec3bd5b0904162e36ccbc1ba8e00a792
prerequisite-patch-id: 41e8b0c9018dd206e07463d9860ab4c4da50d9ba
prerequisite-patch-id: 4f6eea88d7471d47d51c705c6618c00419f3ac1f
prerequisite-patch-id: 965d200e08c9d4d6d704fa11ae9f25a833520bdf
prerequisite-patch-id: 616f8448478b447b484001f4ef7397eb76f5069a
prerequisite-patch-id: 512a0579ebc256c5ded8eaa42b936b5ef049619d
prerequisite-patch-id: c63b826f99d42e045dcff8152dd5251084f53078
prerequisite-patch-id: 8074b3d5948fa1c57035560f79e6d2cb0300acb1
prerequisite-patch-id: c5abea437c891ff606e9e2a0052ec6c99823f77f
prerequisite-patch-id: a822a9fc6c015bb8c6bdf0947b451888657cb6a5
prerequisite-patch-id: 568bced0b23fb534b68c283280a1ba6acf315992
prerequisite-patch-id: 4b58fad816a67b0e3022cf5de148bae08864c16c
prerequisite-patch-id: ddb9945da05ab88004da6fe0ee4db0fe970f78f2
prerequisite-change-id: 20261215-msm8974-hsic-chipidea-9a1350a90e34:v3
prerequisite-patch-id: 59a206568e3fd534a3ab6fe170e282a44b3907cd
prerequisite-patch-id: d6f6758d99c625d279c6eaffc4902120795af192
prerequisite-patch-id: 8b1ec789700e345f9e52d9e8c03ec8a3eaf7a11a
prerequisite-patch-id: da83296a6fc5dbbb1f1fde8f45763f257dc404ae
prerequisite-change-id: 20261229-usb4604-core-supply-ce880d47f7b9:v1
prerequisite-patch-id: 1c39ec3cf7ca1f0475cd271d5f87fad8ac0eeda0
prerequisite-patch-id: db90c6764690b3d73654793d79ef3ca9e98b6979

Best regards,
--  
With best wishes
Dmitry

