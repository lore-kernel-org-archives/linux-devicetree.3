Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798125114;
	b=lx/oxSda3RzUreAkMYZLwPi5ye1L6HIbjeHzl/WT4xlYAAqDco7iKt16ZCMOvXuzOBi8
	 zg6DQQdSghkx6/AEm78hLtVGJQQr6LCFELVOwJhqSudpKH1YC7Zr5eYnXkXN+Ugv/1d9Y
	 7bsOtJ4kaG01dAXMrwnmXruk3oygWuJczijGLcNaUVb9RuZG3lwtH8omlxL796k145mx2
	 i8INTWOwvOcZrGXWZUdEE0YbWb5oZuC69NokyC8i05ufuXT+Hz/K4m/IcYK24fty6T+gm
	 A85GHDFl7RuFrsvEuNw2qT1EDGmymT7jLoTqZnF5pZxjLVhmaxpds0fVNd8s8hGaHPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798125114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=eelD0mov6ctDTaHVq2NGVyyNh0+0glBWT8ZE9R6ltW8=;
	b=jexptmyUiwb0Aeve5MOL+nPwqJ7P6fKclfB5kgk7nt1pF0l0xkuLoOWF8in8pv5u9/Y7
	 kyNP5Nv+jkgDU1U2eE6c/qirL0RHotkqbjRa14qTVg6760woOuLQjKVIHSc6Wef/qzA6d
	 MiRH9GSoT7JusTeEwL4mZVQ2DyZKJUTvYLRf28Mq1HWWgqRmCBqD439jR5Kb+I9y0P0Xy
	 VXlTepcEL8RUgWtjlKnO4hl6MVt//hPRDdDJkgdqIksWiNLsvi77IIO0NI7W+Ymin7SY+
	 B6zy1y2rh2V0D7t3qQ54nAOy5NLPswIvTXumhdwGrRbYhi5aZo8wVciofrmT+k24Pwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="g8Spx/st";
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59A98606A6A6
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 15:11:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59A98606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g8Spx/st
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-33fb4680717so2817709eec.1
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 07:11:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798125112; x=1798729912; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eelD0mov6ctDTaHVq2NGVyyNh0+0glBWT8ZE9R6ltW8=;
        b=g8Spx/stVnO//GC9h1QPJ+Bqa7pHbNGADXJSvAsfqRLH5Nhe9Ragy9Tp8zhE5so1qj
         wCGGT3lHsa16a2j0KRrO4MXd7sC1vrmInvrAC6AnrAqiSgUjaGzilBnLEevtAFujKczQ
         kxcSp7BW1bqAN7NiCKTgiC0ia9CBhvVQPAZipXWkiI6AgVfr7cIKIl9BiQnQBH4J6yo5
         zIxlm+hWUWFM5TTJr+4iaAuPZFk6EAdCvSNCWifkaz5/takMvXAb20q3RSq0xzMeYgow
         6zzs6F8zVFOo43+gCmtUHA/TzWJ9FeJFwIyaiwaNiB7nfW9nban50tVMcP4MYiTzaLFg
         tCQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798125112; x=1798729912;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eelD0mov6ctDTaHVq2NGVyyNh0+0glBWT8ZE9R6ltW8=;
        b=KHrpUBgP6yHmhLbO8u/HE+FsUfz4ozlswhSWCjOtmKU72G2Ma9Q5obZiPHifqYoJvb
         uj29s3mKDSWwHktIxHRwLdcB7PmPtMmTpkv8jTuSmwf0OQZdoH8W9KjgICT350enHk6z
         np2wqKlMerBtyXxTDvt5bhwW4mQlw7dJbjG0EuNXfKMzgqaxz6XDJ/8ilip59HwdnI7y
         GsH/kaXNLlu3+thrTd7OAyqf93HtUnsSduCuNCsAhig9UHbu1G5kykT++Isf782+Pvr7
         UwvCEGi9xlVsE/rjGQ+c1xelShoBeps2FKitmkL/fcwAy9unJf/karrwQ7d3Qsj2z7VQ
         N0ug==
X-Forwarded-Encrypted: i=1; AL+hErG9Ok3tygmIEcH4PxowRMe6bwHhsFKo/tlPSWPaSA7s2goKBmorxiJuNSkLd3Y0rIN5EVq3sJ21yi8y@vger.kernel.org
X-Gm-Message-State: AB4q+uGXa4cD6FK6jQqVNN+fx85mPRHcrAcwrFgrfBtTJEMJ6eICTD58
	rLDIE9KYIZGLsJVZ+7+o6wJhJzrLuJbNuqCuFA4YMEN/6rCP99MUf8v4
X-Gm-Gg: AZFdTZfdRCnDsftwMsD/4fnUe6Ck6FidJopaE8HzBnEfS7o72pZaFnnp95c4GCw7lHX
	cKApecQBqx3CWLo/JNFmU9gtgf7KnauvM4g4DIJpVswaJ+9sU62bA7szvQgh8y2VzcSV6SYoFoT
	Nb/aB8jvAN9UPd+UFG0HgiJn9aa0B3YgWlgCDnXKV7FnUPKgD9QegN7UwMVI5dvz5oocybSqqrI
	nRalgWyyxfJ1bq2ruhC+PTWchwSQDBCny1wmdN56TFPp3yeOJdlYf3BVdiBY9983LaHbElkTdxV
	tTcM5Nv5tmkawi3IejjoqV68rWGaqGbSFWg40vOOvqB5XZ/004MExWZsBK4u9LVLkW26T4ot5tg
	21S/pw7sMbcdJHWCyEl+iMPVm0CTxwF5y+r79dJuQxDTKbZv20n0ybFqthAPcHDf8I3OaguNgZb
	t2ZPQ7JmJlGlfJRgWfsAkTv44rPDDfgoonjFcbCQC8kHRLgc1UH/Ny4il5EQ4NCDLy/3m46GrED
	uGaC+4KpxFAZ7S9bPQmWVsapS6IRDKxygzMxJow3E7d75cRZEbvQRf8Gys0uG/RM7t3Zs45CW3+
	dz9jKYGx0fIaRfH6SRxlwuLUTF0grAzxaR+0VlvSMwjAxPJDZ1zfcrFneazdwA==
X-Received: by 2002:a05:7300:2302:b0:377:678:2309 with SMTP id 5a478bee46e88-38b2790fa5fmr12750371eec.15.1798125112328;
        Thu, 24 Dec 2026 07:11:52 -0800 (PST)
Received: from [192.168.0.108] ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366873sm52429379eec.18.2026.12.24.07.11.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:11:52 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Thu, 24 Dec 2026 12:11:38 -0300
Subject: [PATCH 2/2] arm64: dts: qcom: sdm630: Drop the bandwidth from the
 MDP OPP table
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
Message-Id: <20261224-sdm630-mdp-opp-bandwidth-v1-2-1784b7bd0b46@gmail.com>
References: <20261224-sdm630-mdp-opp-bandwidth-v1-0-1784b7bd0b46@gmail.com>
In-Reply-To: <20261224-sdm630-mdp-opp-bandwidth-v1-0-1784b7bd0b46@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>, 
 Martin Botka <martin.botka@somainline.org>, 
 Alexey Minnekhanov <alexeymin@minlexx.ru>, 
 Dang Huynh <dang.huynh@mainlining.org>, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798125099; l=1840;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=3sNwPbs8GAnd73vnSf9wwDPLfsDbgebTcrnu0eOHI3Y=;
 b=t65qb47F97kaH9qotpre07uaGJjKqHMJISAxXaOmfQ71JsUuFOWxNva3+arzBAaro1pq/Wdgp
 TAMA/iioa7BCuQlGelQ3w/WJtemR5x/NJ1hKsKChnGJzGF3ED635WIf
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=

mdp_opp_table ties a bandwidth on the MDP's three paths to each core
clock rate, which no other Qualcomm MDP or DPU OPP table does. The DPU
driver votes on the two memory paths itself, and the MDSS node now has
the third, to the registers, as cpu-cfg.

Since commit 811c38907eab ("drm/msm/dpu: Drop sneaky
dev_pm_opp_set_rate(0)") the table's votes are not dropped when the
display is off. A Motorola Moto X4 with the display off still requests
6400000 kBps on each memory path and 160000 kBps on the register path.

Drop opp-peak-kBps from the table.

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
 arch/arm64/boot/dts/qcom/sdm630.dtsi | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sdm630.dtsi b/arch/arm64/boot/dts/qcom/sdm630.dtsi
index 517462eb7489..e863d40142ef 100644
--- a/arch/arm64/boot/dts/qcom/sdm630.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm630.dtsi
@@ -1659,27 +1659,22 @@ mdp_opp_table: opp-table {
 
 					opp-150000000 {
 						opp-hz = /bits/ 64 <150000000>;
-						opp-peak-kBps = <320000 320000 76800>;
 						required-opps = <&rpmpd_opp_low_svs>;
 					};
 					opp-275000000 {
 						opp-hz = /bits/ 64 <275000000>;
-						opp-peak-kBps = <6400000 6400000 160000>;
 						required-opps = <&rpmpd_opp_svs>;
 					};
 					opp-300000000 {
 						opp-hz = /bits/ 64 <300000000>;
-						opp-peak-kBps = <6400000 6400000 190000>;
 						required-opps = <&rpmpd_opp_svs_plus>;
 					};
 					opp-330000000 {
 						opp-hz = /bits/ 64 <330000000>;
-						opp-peak-kBps = <6400000 6400000 240000>;
 						required-opps = <&rpmpd_opp_nom>;
 					};
 					opp-412500000 {
 						opp-hz = /bits/ 64 <412500000>;
-						opp-peak-kBps = <6400000 6400000 320000>;
 						required-opps = <&rpmpd_opp_turbo>;
 					};
 				};

-- 
2.56.1

