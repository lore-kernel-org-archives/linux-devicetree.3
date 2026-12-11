Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979746;
	b=lQTYAiCuZg7XSXCx/29jbjBkkxQo6x6dvtmI7CIGOUIOXSO0UfnM7v4rgPqI18juJ+VK
	 jTiJH8ojmVgorTxgkiDWzily4eH1sjFemgMONJ5qixD2hjwoqEPaYVGvyoz5x+/LAbw8G
	 2CzNBDVExImP466wwL9SEYYd8K+8KhRjrENGpKkwJQD+YuZuGMXvl4lDDJrM+/ZnXdgVk
	 GiU96n6+GNAsWGI3B/14G10Vxw/+UpwS60voZ94TSY3e0sZDhv+6Sm00ToXn/vw/ETVgK
	 9UctIvgUQueMb4rrvzm8fUjD3pmx231r8V5HGW4ae9WzjI6iJ5s8l4hTyhVAa2BOjVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=tY3nsCWRi7+ozW9bqwqIHjv5GOhK8X9XvFhV+MnG30o=;
	b=2b7WVeKP7kise3uMaORqoF1bjmZrbaPfcIgXH5KbK+SZhph55i3ln8PPukVH1Aj61daE
	 KXZ4YlDeUsryffKc+CU4Lxbvdc1lXeTnkimCKgYLO8vosHDAmR60Jn4Sg8H8ZgxuaOLKd
	 4RY8v1B4Z1QDhQ8cset2lPeV3sK4WnSGeyXWbRheGvsAWNmVBsCVtr1k/pzoa2ONLHBNC
	 H4Z5sjCJDNKLnQ/gWnWqSE0Ls0MmtrcUiVn7QuNZzUw8+rhkhAzoLYVo3Z12NjlrruR05
	 12rclSDBtV/Bsac2F0+MulPHBv+OF/iwi52OlgG9gYqZ8JCoAEzKxNJaALniG9I6qew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=l3Q3I5Ii;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2671606A680
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 09:02:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2671606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=l3Q3I5Ii
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c55b2b09e44so114924966b.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 01:02:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1796979744; x=1797584544; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tY3nsCWRi7+ozW9bqwqIHjv5GOhK8X9XvFhV+MnG30o=;
        b=l3Q3I5IiuLD0yS7FMQiDqGFsL51WzMXfiyiJLdprZ+9lnoqRZOUXJfpDikjns8KYnV
         eoPXeUecAjWNZOahM7suOvuINlx2xxE1romjeThpJBDx7SP/kpQPdmKmW/rD/WQ35KqL
         WbsuT5zLHcWMRlqrOEwXtIa+KrFiZbTxZRPEtJV8+OWSX/iWPhcy5qQKq+EckmH3qCCg
         KiCIgg+hw8YYSJW2W3dwoOu2rcSQrdV1jOZM9X2bIw9Y2xucEp9u+y2hw/coeUJrSRn3
         xWOOTMNR755WVLS519Ohzo2HJLkSfz/TuCZfE/q/SXpjFKPQYQU6OtIMfMnUfiAiFLDE
         WcnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796979744; x=1797584544;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=tY3nsCWRi7+ozW9bqwqIHjv5GOhK8X9XvFhV+MnG30o=;
        b=fajHZxX0MvDDLBlMlH7lZS9YpsjYQobnbAq/+W4OkYPGc0idFO0FK0B+u5NmiHYxEV
         eovfX5uGJdDF9HDexS2qtsEEjE3J14rRSg0w/7RS9oqJXyUbb4D/kU4chZVrXFhyRb/1
         YA1rE0AHFhl1/RQOcdRJiwhwE+w77oAa9NZ2lLcn1aED2efZcL9CeuiQ8kaEiQLJlBBn
         sJd9U1pZKScVieVWz5VKv5FebappHr+EgG8v2TPLtCVU0UpagXDK8vgxtxRtCY+NwK9o
         egDqo7UEbsdBe1LMNTn5qNRjeTEsugKpnVtrofRBXXIv7f/dd59ttn22sMEi6/vYcKsT
         OLpg==
X-Forwarded-Encrypted: i=1; AL+hErEm1pEUvdr8tb6M/wz22oi3E9A8U1QSbP/V+kYLHDzZStJqfOOUCcN+Gq0YRy0EpSUlBdo7JCeQgoyX@vger.kernel.org
X-Gm-Message-State: AB4q+uHxvL+WrxZyBNBsIPe4g+G8Ksbjos15NSg1ZP4DcMVPQW8hdQ1s
	j06nQdWlavhgOSsLeTUI+jIule1JHCQcDIYLm6QZQ/o3EIhGzWGBjELTrxHITOAw4Ik=
X-Gm-Gg: AZFdTZfwJ9HFXNorqaRh1Rffl3+YwyxZO7ktLFVZVN9ZiCSKasA4VoFEaSFUMAdYyR5
	NKZGq6LCfTS/kCrUG9JHuwOp2Vcu/3kWHBhzF9UZCKY08XaldZLV9xsVTKYpqZM4r6lgdDl2iu+
	rlvGnpCbbUdJHE0shIz6/L26EN0GSnbnY5eoDjcFqSR6WHRdve6vNEqnUa1+tKMJn3NtV3eMxFA
	H5cGPzxYYDf74PPZiAqx0X2VjUTNsPUAO2mfpuF+PFrTsT4gWjeFCnE3a1V0HMKA/7gmZ6dd9vz
	uF+vQAJc46hz3B9ELrLQw6uLxVOxiCvfHvTOvnA0ewf+F8FMnDBPw37gcH+K0g+lJpv8cg9ceFs
	DUyUAZMiWTP+F2PlDrUf2U7SaamGMHrFiPwN3IPDaQdfheSJgX5DMLxSlaK4CUb6NOD8GPe1Cx8
	6Q2YT15kCs5pfV9bzai9Z53i7tA2NAfl6MTF0G0PWtxXgLUMm2UHHyLlXwHPnT/Giyou/SZufvX
	Fnt99THZTBTllsmFHULJks7lHmKwiVDo0gxVhvd6lDzdd1b+NV9OmhbTMMHTdjGikFgHUo3uehW
	DaW+9jnqthL3olo/47giyqTPS2lfipKsew1DR9NUlCBa27wBMrHnVAXt+ca1SabZsuRrnHX+Sa3
	XMeEvCila9XjqBc3FMOyNRIWIdR+EjA==
X-Received: by 2002:a17:907:fdca:b0:c55:8852:5272 with SMTP id a640c23a62f3a-c55d151d3a1mr112790966b.47.1796979738193;
        Fri, 11 Dec 2026 01:02:18 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d094ff44sm60362166b.26.2026.12.11.01.02.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:02:17 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 11 Dec 2026 10:02:15 +0100
Subject: [PATCH] arm64: dts: qcom: milos-fairphone-fp6: Enable GPU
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
Message-Id: <20261211-fp6-gpu-v1-1-2059105a9356@fairphone.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2NywqDMBBFf0Vm3QETU4v+SnER42inYEzzKIL47
 02bLg+ce88BgTxTgL46wNObA282g7hUYB7aLoQ8ZQZZy1ZIIXB2LS4u4a3RoutIKHWdINvO08z
 77+k+FA5pfJKJ3/nf8PRKORGLBqMOhGZbV459ZWmPWDK1guE8P1LzmRScAAAA
X-Change-ID: 20261211-fp6-gpu-73a199e1445d
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796979737; l=933;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=Qad7flezcf+y6Z5G+R/aRARniaeN9wX6hO71OYnfrfc=;
 b=diS9oWnwVZm4/XzdiVESA/nve/jOG5dbYtgLZxA6QfoloIY8M5bLF4RqAmvY9WUoEST/e8UhT
 2TIprlxSh3sB640IHoNNHS5k7U7sNVAFErDk7t9bkve4EIW7LYtb4gK
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Configure the path for the zap shader firmware and enable the GPU.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 arch/arm64/boot/dts/qcom/milos-fairphone-fp6.dts | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/milos-fairphone-fp6.dts b/arch/arm64/boot/dts/qcom/milos-fairphone-fp6.dts
index 0799645a4380..5869fa61496c 100644
--- a/arch/arm64/boot/dts/qcom/milos-fairphone-fp6.dts
+++ b/arch/arm64/boot/dts/qcom/milos-fairphone-fp6.dts
@@ -662,6 +662,14 @@ &gcc {
 			   <GCC_PCIE_1_SLV_AXI_CLK>, <GCC_PCIE_1_SLV_Q2A_AXI_CLK>;
 };
 
+&gpu {
+	status = "okay";
+};
+
+&gpu_zap_shader {
+	firmware-name = "qcom/milos/fairphone/fp6/gen80300_zap.mbn";
+};
+
 &i2c1 {
 	/* Samsung NFC @ 0x27 */
 

---
base-commit: 43e43ba26bd6085bf63c91fb6ea07fb4195b43ce
change-id: 20261211-fp6-gpu-73a199e1445d

Best regards,
--  
Luca Weiss <luca.weiss@fairphone.com>

