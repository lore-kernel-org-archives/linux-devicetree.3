Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331045;
	b=xO7o8xfdYYeE5VqxKXSvFS8ueRfPHHFnBG22FSML1OL5CeDPDYRyUG2RMYbcDkZZT/fM
	 Z11ZYJXF9TxMiVU+T7QIUsf3wJ04sdxClQFETt/TjAwlmWL6d6y0bDwZuzu431/QQ4jH+
	 WQX3r3bgvJCm+E+BJ5ZlKLdWWAdEuc8N8tlq1J3S2VN+aczR6RpBAl9ZznDKSdJNudqJa
	 HouJ8nZXWPWXXbG9BpjhYCPNUsg0pJXdoRUML3Ypu42HDsYn1ooy65Jdd1TE2cY2oHmgg
	 dGTmkdHoo4c5573dpO0mvz3ZBo4J7yLjKtOLI8sIelQ3ICbryA4YKPGnuI4O6uZ8IrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331045;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BrvSV+xQ/8b+a7Uc8ZS/47ewTSX9lzJFLEXah+lz1xM=;
	b=JPCFgqoi/iCTrBZ+G/uu75MnFoPiQUaaqJ7VuNZk8KiyS6eh8zD+batlyfrJ9LQhWUf6
	 jGIc3kRcPU+9CFrUyX55b8ulaYr7a8p4lXLiNMndXBD/ThhvNXYM4P8ZzfCIdmXIa6WjT
	 XHyy0VtvUvYa8wuzVACD7Vfem3vo/eH9zlD4ZxPxbdfxJL/2B73cYVffjnQaR4IC4z8jl
	 Hdpr9ZLlIpS1MAKl1DviST0qgK2eIAJoq/mvj0riGffw6iw+bFpuHyV136yCCOF1DV02w
	 nZ5FEZAaizEcnBmJotPxn4mUcmvDwuG/B7YqKk3kfAPMT9gGvnbvqLTs4aH7m6cQTaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cZ0nvKS2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="hD/J5jIY";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A484C606A329
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:37:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A484C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cZ0nvKS2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hD/J5jIY
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8vShP2763127
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:37:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BrvSV+xQ/8b+a7Uc8ZS/47ewTSX9lzJFLEXah+lz1xM=; b=cZ0nvKS2wqGs54r3
	TT7ieomuwNOjf7gulXZ77R+g/qTCedwZO0W2AUwKB9ZPN2FjVpEWxHdfaThyTG9u
	I6Xf7/Rr678pbVtSiOCl5tRIYUUIgfOCa+XnMvCACyTNlMIvT/V5ZWvm5U1F37P3
	/eh6RHzPQEhgag5/FDU9Q4p6USu4nbJk78+X+jgt2mGkEfYmjk5pF7h4QYsbF+36
	jFlHzEupORufAobP4T2PINtUO+jtocaO6DOuBsaa9FluDxIc7B9vtNDWEG+Hd/pW
	5jHEDW0EfcEKhgWWreFWGRFy8pazdSX1O/TfnWENaL5LGrJpRs5KjCL2ptXpsumo
	twJv/g==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5saufy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:37:19 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-536720195ebso10896731cf.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 02:37:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797331039; x=1797935839; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BrvSV+xQ/8b+a7Uc8ZS/47ewTSX9lzJFLEXah+lz1xM=;
        b=hD/J5jIY8/PhkE+uW9wI6zsHAxOet8fPA2QcdLXIAQWSJb749fC4MUFsYeXhNhliy9
         yYDFM/yykwwgMoAGeL8EXMbJunzJGNycfiDVFmGNIz7vX/TrLth33vRAwyvRZg+fQQXO
         7vqo5vWuQBx9kkes6W1a7eoJjU8mwNXTp0dyj/VEFHWKEMbyrnM7nFSBRvJZX3KyHRJh
         L1+rcPnnk5iLtn2rq00fre39dbSeMfYTfKcmlxD9doMeHKHDnzVxK7thfunIpvAfVmqv
         +HDGehkdIM4xG/p/M7hXP2gLqdmFFn4PkUZN2+2G8fpNHNOtpTid02KqKCQh0yoYtb/r
         66fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331039; x=1797935839;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BrvSV+xQ/8b+a7Uc8ZS/47ewTSX9lzJFLEXah+lz1xM=;
        b=Uhu+hA7Jxr8awHmF3eCqc0qPh0s/Mm9B+igAlO+4BhPB8a36eksFzZXWxFwf35yfDp
         6tG09swaEseC/hPybPiCoyv543P2gvGEYW6krX6rBi8Db6NdoCAcQwEk4q+nd18FvATR
         o1gXHgeMvn/TYi8FFjtlByVpiGSOXZVaN7ERH/2Jtig47pVzBUuqya58BKM5u70RF2zk
         p1AMsqHBAMGiSJ+PSyUP3hcPnyy1oyjot05WlFtLJssJxLCnfYpUQDleCi0ABmZjOKl0
         mqcZc/9yfNavSIfpuNnK/xkIduNGccdw6kqNLbGYyE2HcXGRYXpJd4+Iha7fFaMVURbA
         4GOg==
X-Forwarded-Encrypted: i=1; AL+hErEhLmSwYb5bH2eulBAnTac4WCKY0kWoD/76lZGnrFL/E70Dg+WLh9AbPf7t/TSY1p8quRTL88ISD00+@vger.kernel.org
X-Gm-Message-State: APuU4Z/3nmt6l+nUqcnDY6k5TdEmNtO0Ma2wyLZH61IGHiYmxPNCdxJH
	h8cS2ca16qQeButeWEFVrZCn80C0xRxyYDLt19AxCqNSdHik9arpogOFL2C1/c63RQkbIDXtlV5
	Dembi19QBzOYyE2cf/hQFa7vDbLeoHXasrLT3psE06UE0wYZi+T4Jg/kdrHf/aE01
X-Gm-Gg: AZFdTZeDu+/qmjzg8oqvaO6dZoZ8RFbfoFtYY/35KRvO6NIgd+BO9Rd7+pmrdJpL1f5
	nAaz0+YEqqjmX+9IP7BU7MHj23+k0fOJnJsQrLZXF4RBfaQQac8E/AcwKo6gkLNBiEUvFWw/sMn
	gbrVgrh82YlintftN5KE2dDn9tT6Jn2Mka1BUuCTWKBl0AUYDQIMdshHYpW3h/fVSk+jR3IGnav
	ucme0wjnxvHCGRFrWDI9qkAtLIQI9uHfdszHqBEc1xq31hUc1XIFWCUJ51ZsKy4DG7I4ZNrhHoQ
	5nQyTTkIu81JVpSYFWqItJQq+NyK85mv4KOXS9SbRThIjVzN+2JPqjrNRjW16zl31erYkvRO3yf
	dGzGdzFkWIqWS4d5Dkj8wbQphH1KbUHGrmJ49M9ugZr9JZX90E/m0NcyHbisEDeECRhuq8ayVi4
	wPCNMgJsodEHfAHVkdYQXIih80
X-Received: by 2002:a05:622a:14d1:b0:536:9a5d:5e79 with SMTP id d75a77b69052e-5603025c1c3mr29449131cf.54.1797331039346;
        Tue, 15 Dec 2026 02:37:19 -0800 (PST)
X-Received: by 2002:a05:622a:14d1:b0:536:9a5d:5e79 with SMTP id d75a77b69052e-5603025c1c3mr29448841cf.54.1797331038914;
        Tue, 15 Dec 2026 02:37:18 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27bf1a3asm254198055e9.1.2026.12.15.02.37.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 02:37:18 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: linux-kernel@vger.kernel.org
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Rob Herring <robh@kernel.org>,
        devicetree@vger.kernel.org, linux-mips@vger.kernel.org,
        Paul Burton <paulburton@kernel.org>,
        =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH 2/2] MIPS: malta: Rename ASCII display node to 'display'
Date: Tue, 15 Dec 2026 11:35:43 +0100
Message-ID: <20261215103543.26650-3-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261215103543.26650-1-philmd@oss.qualcomm.com>
References: <20261215103543.26650-1-philmd@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfX/8tm4Fmfjud8
 rkTu+Fa/NF+7tjuwUetBi62mxragq3P2UkhHR9Fxy8AcSIO9A49Uhc7x7UsADdNu1AENHZvMANa
 SAIb9dSDx90IXalp1tM+ub4XiY04Las=
X-Proofpoint-GUID: 85AzpDbj_2pQ7zHqDBrJjG1Ag173aJEs
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b211860 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=pnWWjdNhJ7vXZtAucjUA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: 85AzpDbj_2pQ7zHqDBrJjG1Ag173aJEs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfXwls1rhFw15KR
 4MPmhQ7x1pRlGEZQCg5f0mIwqUbZdLJTw3uetEydKFcMtppFIgwrL/DoRLWF29NFMvzLsJWgqs3
 bN79JCqCO3GQh0ikP2xdcYxQ2iJ01jF28WZpCw6TEUV37gQOX+sU8bLzW2U1xndHsAsSpc9PNnJ
 ptsBV8jSA8x8tfqbBrC7j1AEVMcF2t+KX6TDE6aIg5F/8psXyYRRsb9uUWE9JzPIS5sFGDGWKQG
 M3ZBEeDQWQiFpJiF7B+NmoLnB4np1m94aO9NT9MGGfWIolJvpGVi7KNssGFnMxtXDU6XRKuyWBZ
 NMraVBFrSxqNPPgwpp1TmZ7dPctKFRtCRAMEES2xwh+SJoYEOibAhH8KDx1gx3K3d+xQYVqg56R
 002BdBt8DjleZAyxoT9+GjJQ9CQTR/z1k6uMHxhCJRo6/QfF56aUHSYTbwGVcgeR1u/BejPxFiy
 iR/9ZPsrwkYZZ3ZcCPQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1011 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150042

The node has no 'reg' property, so it should not have a
unit address: dtc warns about it (unit_address_vs_reg).
Use the generic node name 'display'; the manual calls
this part an ASCII display, not an LCD.

The platform device name changes accordingly.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 arch/mips/boot/dts/mti/malta.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/mips/boot/dts/mti/malta.dts b/arch/mips/boot/dts/mti/malta.dts
index 23aa531da465..9c1235d0af06 100644
--- a/arch/mips/boot/dts/mti/malta.dts
+++ b/arch/mips/boot/dts/mti/malta.dts
@@ -87,7 +87,7 @@ fpga_regs: system-controller@1f000000 {
 		reg = <0x1f000000 0x1000>;
 		native-endian;
 
-		lcd@410 {
+		display {
 			compatible = "mti,malta-lcd";
 			offset = <0x418>;
 		};
-- 
2.55.0

