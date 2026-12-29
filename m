Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798559472;
	b=5jUMYkw6HwwhZNBB+cOFM+OUaas4JvpGCrGm8kO4XD4zVcg2niC49nyXxvrEaOrKbY0F
	 cLhzPE5aBcEyjK+7DiJnL9NH+dbGOqzmlrNhQ3xfh5rn9crj7bBQwDLA2+VO2M1lOCP90
	 nrCoA6Ri//yv+OOg7EPJNBPZUirwKHES6V/4YAzH1lwZhDti06AAp7Ug63gMzQHq2Jyzt
	 eZ+0EgAu4KjevHLHMk6cxHTvj3paJWJz76v896MgQXCSBvzKBY7VqCWcN/SIr2l+eO96u
	 l0M003ZI3EBa4+d8reqi+9BL2NAj3XlNuZtdNKPHcbxMWITlcbjBmsYZ6fEVDeHkCvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798559472;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5lTTD5eU289ysppTMbk860YD/MBX6Y/dhAl8mKa0mn0=;
	b=hbPJyRMzlWHkGiQWgeCGEkKsqrXXplyfWOx5cnLnHKYIfGVLKAzn+4+HD0TdOe4P7SRq
	 VZ6uDJcJeJtzXtVZIdGZmIrvCHq72qMCzjj+p0Ibp1+FxpXhHNU4vudbtPf6fHgLa9Bi6
	 g3up/smT7M4keNfPc7gp6TQTe0U4HPTMeJ4LANhWAlOJSYvIhlXs8LBB/OCW+ZdA+rv2t
	 tV7G4CL3baUyboSlticvyvRXDw9cZAA+YU0+clJagq6I8FYAZ8YbpQ6uePb247KpBJxK5
	 IUsCs2bDnbe+G0QNCiTkHr1PGQLMfd+qRWMVBcb0ijZdA8GXwIpgKszg6FMGsEv+Vwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RmpTSBAB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dmfa4tR2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7F51606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 15:51:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7F51606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RmpTSBAB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dmfa4tR2
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTFUwrS571233
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 15:51:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=5lTTD5eU289ysppTMbk860YD/MBX6Y/dhAl
	8mKa0mn0=; b=RmpTSBABC8S3qWuFDpUs4vT+QksVyhogYZ/pq2btPdr+FVSW44P
	qo+n8lFRh3bUvqlIRYfJzWEFnYyoIqZgnb4bT5Dp656A3nvB3+lTqF6jG7UHilDK
	LhOuSTAeVY9caQTLMfM+wsdhn/AdKvoSoPlpx8JmxrFNZPzlysc699aI7xmR5hUj
	JB2xQolfw4KheK36Ta6Z4fuJTsWjsbXnnQgQ9H/P5fesF/Pr4iAdHGOIupsOck9b
	VOQvVnvsaXhxYcusOlihgA7nUFD1rTQJTw6pFKJvEVka2e40eYsge5HQYpmK47+p
	n86PktNyIG9u+GExYtz2FHwhrdg2dfxFNDQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jve9x8a1t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 15:51:10 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bbdf41fc50so6503359a91.3
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 07:51:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798559470; x=1799164270; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5lTTD5eU289ysppTMbk860YD/MBX6Y/dhAl8mKa0mn0=;
        b=dmfa4tR2n1QxWeJK12YswepFSESsawjppk0IMCnR9GUphIHnVTLJrvrHWhd6QlQDZR
         IifkPqJTDUy1dVTrZfTgAG05AsB4uFfS0jm+I3HUKQihYLQ9zOQfvtQghyn4y/lO4sJH
         JFHH74Ioc5+Jd+H5Y0kfugtn3eisT8tN+9B9Q8atDcnxoywjY0Sy4/ie3YIkw9U9syMQ
         Ze3MNrLpNQRi7XxSvsh4wHBBAgP42lhRB2/AsynOanmEUovK/8aklUiGJJ+nvhkEmq+g
         qsF8cJMgI1UXI1nSGqFdJXqjF+/L90EUZELg1Bzgr9rGOk8kHBExz+xyfWX2jtpkgaaq
         AZ5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798559470; x=1799164270;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5lTTD5eU289ysppTMbk860YD/MBX6Y/dhAl8mKa0mn0=;
        b=YgH1428RR9wZIRn3UWffcu2PiafgYishkYige6NLrGok5K5QXv9adRXAy/JvZzwQVo
         3b52LC7N+714GsrHujnEWlaDHnX9utCOQVnx+P7BCp/I5u7eZ+KNBEN12NZFqEJnPoOE
         hvOpWpOPmShto2rIga6EYECtJxYr0ibSL06U1lCh9TbUIcBcpHtuNXnYNbYUpXe/ZMAu
         WYrWwoWj9XwvmY+M3bXDJ9c/jBE81YgecbF2OODn2FMohKdeVKYGzuOBQS1jNEFie5ve
         ayMw/gNZUnW9H0+LOjFaNJGoEE88jh+XIyidHMIYnUwi2tm6a3pKou8N/Q6+Apx4uf2H
         st8A==
X-Forwarded-Encrypted: i=1; AL+hErGtejXxOoODcQEimzYVATADcOlR7a+pjSys8KvwcEFmqt1/jxz2ZbPF0EQdP30N8r2YHGPm/CkStf7R@vger.kernel.org
X-Gm-Message-State: AB4q+uHlJvCelnES3pqCwW0eB0b4hhQLYGpANrV0IPIlCcYS2kBubsTP
	awyAHEGc/XLr9EIIiW8Z1UCJV75AqEqxq0SSTFqE37pLU6jrAnoalGWzyEgrfOWuUrnKccR+BKZ
	7hAosUbAvHRWrA5Ni6PGDCeb/tKUlq/udR8NSQblECuNC7HCxSjmRvO3twu/oJCs6
X-Gm-Gg: AZFdTZd3F96fofJoxf5+0YsxFJp9DSexKm502Br/a3S1ldp4qJoFjRQXSodYA1huciw
	45fcPgMDQShz1AxPPrWSbtRx8g5Q+r0Yk3ulQKnxWNTii9xtbpm7471piUwC7wJWSWuPshU90dY
	fb7cbvwRtOPjYwnboQalGm69xpr2IqR7JK0Ab3fKpMTEf9YYlQKxSRf3VyDvVLWJC+EFTsBtAd9
	41SQ+Lk/WqwxF+Qw+X3gJqZD8MEajIguTDEphH6Yr65RvmulSbcVHCjvnRVtbNF6DJkM3J/L3i3
	uCBrwfiNflP5M8kQWYY2pu4iDL7KEa6SovIxjsqVpRZL2BilstoUr4plNUfnWKFpJWEjVoAfE44
	8VOyx+WrFUbCA4dhvS79FcSzmvS21jsyOI/RUhlDAp2+CLUcFJkCeRCUSL54j+LeYirDnsZB36e
	hpN0uCCg7FhyWIOGc=
X-Received: by 2002:a17:90b:554c:b0:3bb:8531:46d3 with SMTP id 98e67ed59e1d1-3bbbb7c5551mr19021873a91.41.1798559469792;
        Tue, 29 Dec 2026 07:51:09 -0800 (PST)
X-Received: by 2002:a17:90b:554c:b0:3bb:8531:46d3 with SMTP id 98e67ed59e1d1-3bbbb7c5551mr19021854a91.41.1798559469348;
        Tue, 29 Dec 2026 07:51:09 -0800 (PST)
Received: from hu-rdwivedi-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcbda8ac21sm2253233a91.1.2026.12.29.07.51.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:51:09 -0800 (PST)
From: Ram Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com>
To: andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
Subject: [PATCH] arm64: dts: qcom: hawi: Enable MCQ support for UFS controller
Date: Tue, 29 Dec 2026 21:20:26 +0530
Message-Id: <20261229155026.3499170-1-ram.dwivedi@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: V01XBRCmI0Bg7pzn_lSbEt7aDtgUfjX5
X-Proofpoint-ORIG-GUID: V01XBRCmI0Bg7pzn_lSbEt7aDtgUfjX5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA2MyBTYWx0ZWRfX6Mr5SDOAkCTQ
 o3QwjBtPd0uNXGsApLULTJ3hK2RsSAw+yECEAtfdfUI3j2mFeljMJUix+7GwtuncJHf6fecRyi1
 Dv0+NELRZQOjYxCXUwbadnI1UwUHTCbQO+4QyuV6Itcko/Kw5nIEOiw7rcW6d1tb5VX0EI96sVs
 Ufy0j8PY0NQ01A773mZsc6vBZjXJKFBqy/5o9+sjJu5RUgWo/D+2O8PHOEXrzkAt86qncbPE5kg
 2FkJ8kW/4+4IVf8YXifWzwvwk0da3ABqfDk3HsKQfC8cdqbOFdCGKDYBtYLWewaTUqlSGn9L4pN
 oU41chbWDXuwzruLhwUIXQQNmhb3WZa8Gc1+IzonVPCZNp9OjSkhTw4JJWr5TYZWASDB9VY5+XJ
 AoOOxeGjYlQpXrDeXcttu7OIgyrji5FtYZXhZqOU30PLUb0qmqLrXO6Zk2II0FNojxRiDD4aZ4u
 3LdUzhwthpx5y2llVPw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA2MyBTYWx0ZWRfX3m6WzADbf4K0
 ElOpUimiXWXkJdVTH5V7o7AfSiyfCvhDNFwQgsptOphOSZErjtHupeNPgzqQ4bayhtnC4JqVYna
 loW6RYEV3PoktKHvtXRFhxY+W6PEUPc=
X-Authority-Analysis: v=2.4 cv=KYxHIgYD c=1 sm=1 tr=0 ts=6b33d6ee cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=HDk260Wb4rFpSbbHiq0A:9 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-29_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 clxscore=1011 impostorscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290063

Enable Multi-Circular Queue (MCQ) support for the UFS host controller
on the Qualcomm Hawi platform by updating the device tree node. This
includes adding a new register region for MCQ and specifying the MSI
parent required for MCQ operation.

Signed-off-by: Ram Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hawi.dtsi | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/hawi.dtsi b/arch/arm64/boot/dts/qcom/hawi.dtsi
index 77d704fa6cf7..66bf6123c5d3 100644
--- a/arch/arm64/boot/dts/qcom/hawi.dtsi
+++ b/arch/arm64/boot/dts/qcom/hawi.dtsi
@@ -3333,7 +3333,10 @@ ufs_mem_hc: ufshc@1d84000 {
 			compatible = "qcom,hawi-ufshc",
 				     "qcom,ufshc",
 				     "jedec,ufs-2.0";
-			reg = <0x0 0x01d84000 0x0 0x3000>;
+			reg = <0x0 0x01d84000 0x0 0x3000>,
+			      <0x0 0x01da0000 0x0 0x15000>;
+			reg-names = "std",
+				    "mcq";
 
 			interrupts = <GIC_ESPI 329 IRQ_TYPE_LEVEL_HIGH>;
 
@@ -3373,6 +3376,8 @@ &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
 			iommus = <&apps_smmu 0x60 0x0>;
 			dma-coherent;
 
+			msi-parent = <&gic_its 0x60>;
+
 			lanes-per-direction = <2>;
 			limit-hs-gear = <5>;
 
-- 
2.34.1

