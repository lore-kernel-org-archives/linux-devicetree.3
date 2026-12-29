Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556729;
	b=f6OQ+D56xBeZxN35l4DqQ1jWxE8r+Pu9b0Zzgl2TmBiPKSmrUgwfLysmSZHrz/bJSI1w
	 5Vek3DKBXIfmzLCPGANo1NBHSce+XldGa8cXau9zEOrWg55CmDC0DIfeh6xSvhwxbq0sZ
	 0y1Zs++sdlcXGiW2pAHf3n8kUjPDTUNyE6nwGfsm1k65bnPmoFnQVIDQqc66ezqpI8Yr7
	 fUMJFXftzjZ0n3jfjJGLySIh7sBL+glvih1OAejTT0rQcpmyV57Q/dUcey1bbPV7yZIBf
	 Kk5eOzzYOzIGNhzp/w4xmlJqyAFhUXyQbHRUU42OjrwuO2ncp/DV0KIwW9OBkaiMpXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uTHxtCrO7FOSULEpccPl9sfouG9eHsYWIpT7q3DSABE=;
	b=v0J71HkgnCFveu62VNiD5to+y1hLe8R6C8osIvzsIIPFV6Gkl6F6e/K0QszFBcZbnfTX
	 n/2b1xPZwk3bnmLm1531PisPtDJGqKQmlQ61ZrcEH7bbKZzS+CroUXXxhzeMDdK1MXM7q
	 oKTKU+eHQ20QUTJcrWU3Kir1/+xzEL/tzpwXylt+sYn71rRR6qdIm+gm+2laqBC0vYUU5
	 S40trJTFVoNq2ZTOR3iJK3vq+KcDdRgIPMTO733qHmSO1LTv1FNHcqCBi+opDSGOuGM9H
	 RMZnO/FwHu+prk1OtL8+5n9L9HTh3rarxCiLLlBYkfPlwXfgCXh/xX0syergeT9Kd4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aeuoZERv;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE8D9606A6A7
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 15:05:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE8D9606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aeuoZERv
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so43150015e9.0
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 07:05:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556727; x=1799161527; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uTHxtCrO7FOSULEpccPl9sfouG9eHsYWIpT7q3DSABE=;
        b=aeuoZERvxTQKoTkObdimH3nKvvyvF4KegqNaEXgyoWCLfu3zTh/0F5NyJuuI1SdqZq
         tQd7rOa4IXLTBQqjQtnwlh73ufixnwFW9vu9YI9k3CGaMV1UoCM5/u0FbxUcfpx8jwsg
         kkMoG9vg7HB3uEBtQJ32KoGf3Gd1EEMzfpOP5Gvp1u+IoVmo6Ee3yM5JhGpG1DruPJtQ
         wli1pbVTBgZtkBOLwR7/EBABze9M1pp4ZmfoApB29ZZGTjtCgpVa0Tto4fxT/S/veCnu
         bzb16QGc54/82487ZA2tMLfmcwaNmhi65dGS326wLLAzZe6LKTyMK6FyUBrjSGgDmJLX
         pz+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556727; x=1799161527;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uTHxtCrO7FOSULEpccPl9sfouG9eHsYWIpT7q3DSABE=;
        b=nATzLvvv2NMQxrm05x6v5L4sm5ZsEgp2EsYKBQoCXeKR+LhxYsGu2OuofDtSSYiZ3v
         +ncGz5eiJKbh4vzkSVsr+b1eayDIH0jbdUxKCz5pkyc4DMp6F7jouu1LvuE/Bq8sTdph
         RCdSSeS/A6Rp0JFxobdkDCIxBNzTbDajrLVJNk9CMqsLsMczJo/ZQcGvu0PGW13HTfO/
         kh2oStRY9Kc7r6X6Cnf0DYR59IVrbwpzJrXsy8+muID+NXJGjbfOWFSM4V57Nb4EYrgM
         +XWYbXGme7GBTgxHgqZ4srroe1mce0vDK56eBg5dM0uXc0Wc5XrhI/rt51sof4ZOjsOp
         sqYw==
X-Forwarded-Encrypted: i=1; AL+hErECcl+2n0UNzR975UC/gsucewd+nFisEpNwCGsjJFSNVE7ta82XVWxo6/NNyBOo8LPZmpGJuxKLBZVq@vger.kernel.org
X-Gm-Message-State: AB4q+uFjx4a0s1Ua3NCJRozeBmcUC6DeU5UpMN+iCYNAtHn9JqBKTnER
	6b/LcM32g5SNj9ab1rnSD5ArgyGVzcxk52Idjhx/+CYmAWmGZ1Bc3MGvt0GooXTwi3E=
X-Gm-Gg: AZFdTZczQ5OHdaALDQ3fHY3vm1IXJ6jFbFVgy6igszAKB+xNuF7QP9IUn5jZMS/lWlO
	npjObySf53CorRsST8RN9zmKVzSyxveZF1tFytZEfymyUUH/ZnQN4CKXH3v0yT4gfGSQvrJysNM
	3QX8OWvwxJ2KhnYtUDKw5mht4NvKr4qkNSvSK/tSR7X8EqnJSW7GHAptdQpzUunY9X3TTUq25TO
	E9GCWR0iaji/zYYYl6QsUGpJHBOiZBjXfa4ubi3T50JMFr/eWGVuafcSXvn6Ba4ZBn5cUsXRf7/
	J4E3v7LtWduNRrSuaWEqh/VvPeLr1rCpVTZVGK8tZ1cK3aQuoX3+WTAdiW0iNnZoPqjRlHl0QAV
	iWB1Lvplr5oNO0ywqb94yU03SWScLM5CqU486eD9G9awuOwM6WMFiefBrWRzgbObcAPOamEdtYC
	nRnQvuTxiBBvPlkDgHDF4+IAz600Qg79x+J3vJFbxgfyH5WE098vdG+XZlj6SNxs3ZsAEltC7yi
	FImKThaKlrJj8NByKnD3lq+yIlsJwa6PIiw5BHisEpu3kw3CgZjOiVhZO95ve4Kbk1zBQUWFOWz
	QgAKeoypErDMP2RjiasfGW8+sDLyxZQO838Tw02FCF4lk0gFiK2Ggmxk4sCWNBrETbVexOkicIi
	r6lYsla78M31hH+DamRoA1LBsAEDj0daLoRnhwVccYckPngR1M4xWyZSw2/QafggqU/E7DzzAig
	==
X-Received: by 2002:a05:600c:1989:b0:4bd:9efd:c3c0 with SMTP id 5b1f17b1804b1-4bdcf80cfe1mr380875615e9.0.1798556727039;
        Tue, 29 Dec 2026 07:05:27 -0800 (PST)
Received: from Developer ([216.234.217.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm845813615e9.13.2026.12.29.07.05.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:05:26 -0800 (PST)
From: Seke Kazuru <kazuruuni@gmail.com>
To: Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <tatashin@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	liveupdate@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	regressions@lists.linux.dev,
	Chen Pei <cp0613@linux.alibaba.com>
Subject: [PATCH v2 2/2] of/fdt: warn when KHO data comes without its boot memory range
Date: Tue, 29 Dec 2026 17:05:05 +0200
Message-ID: <20261229150506.1644-3-kazuruuni@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
In-Reply-To: <20261229150506.1644-1-kazuruuni@gmail.com>
References: <20261229150506.1644-1-kazuruuni@gmail.com>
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

early_init_dt_check_kho() returns before kho_populate() when
"linux,kho-bootmem" is missing, so the compatible string is never
checked. A v7.3 kernel passes the range as "linux,kho-scratch". On
arm64, a kexec from v7.3 then boots as if from a cold boot, and the
preserved state is lost without a message.

Print a warning when "linux,kho-fdt" is present and
"linux,kho-bootmem" is not.

Signed-off-by: Seke Kazuru <kazuruuni@gmail.com>
---
 drivers/of/fdt.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/of/fdt.c b/drivers/of/fdt.c
index ecc923102..01c82770d 100644
--- a/drivers/of/fdt.c
+++ b/drivers/of/fdt.c
@@ -939,8 +939,10 @@ static void __init early_init_dt_check_kho(void)
 		return;
 
 	if (!of_flat_dt_get_addr_size(node, "linux,kho-bootmem",
-				      &bootmem_start, &bootmem_size))
+				      &bootmem_start, &bootmem_size)) {
+		pr_warn("linux,kho-fdt without linux,kho-bootmem, ignoring KHO data\n");
 		return;
+	}
 
 	kho_populate(fdt_start, fdt_size, bootmem_start, bootmem_size);
 }
-- 
2.43.0

